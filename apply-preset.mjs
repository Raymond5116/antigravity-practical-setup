// Applies a Powertools settings preset through Powertools' own validator.
// Usage: node apply-preset.mjs <preset.json> [--dry-run]
import { readFileSync, copyFileSync, existsSync } from 'node:fs';
import { homedir } from 'node:os';
import { join } from 'node:path';
import { pathToFileURL } from 'node:url';

const args = process.argv.slice(2);
const dryRun = args.includes('--dry-run');
const presetPath = args.find(a => !a.startsWith('--'));
if (!presetPath) {
  console.error('usage: node apply-preset.mjs <preset.json> [--dry-run]');
  process.exit(2);
}

const pluginDir = join(homedir(), '.gemini', 'config', 'plugins', 'agy-powertools');
let settings;
try {
  settings = await import(pathToFileURL(join(pluginDir, 'lib', 'settings.mjs')).href);
} catch {
  console.error(`Agy Powertools is not installed at ${pluginDir}`);
  process.exit(1);
}

const { patch, appliedCount, skippedKeys } = settings.sanitizeImportedSettings(readFileSync(presetPath, 'utf8'));
console.log(`Valid settings: ${appliedCount}`, patch);
if (skippedKeys.length) console.log('Skipped keys:', skippedKeys.join(', '));
if (dryRun) {
  console.log('Dry run only, nothing written.');
  process.exit(0);
}

const dataDir = join(homedir(), '.gemini', 'antigravity', 'plugin_data', 'agy-powertools');
const settingsFile = join(dataDir, 'settings.json');
if (existsSync(settingsFile)) {
  const backup = settingsFile.replace(/\.json$/, `.backup-${Date.now()}.json`);
  copyFileSync(settingsFile, backup);
  console.log(`Backed up current settings to ${backup}`);
}
settings.createSettingsStore(dataDir).set(patch);
console.log('Preset applied. Restart Antigravity to see the changes.');
