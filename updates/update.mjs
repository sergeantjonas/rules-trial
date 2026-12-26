// Stands in for `platform update`: a managed file, and the versions that belong to a release.
import { execFileSync } from 'node:child_process';
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
const version = process.argv[2];
writeFileSync('managed.txt', `as in @vyoh/platform ${version}\n`);
const text = readFileSync('package.json', 'utf8').replaceAll('1.0.0-rc.5', '1.0.0-rc.6');
writeFileSync('package.json', text);
try {
  console.log(execFileSync('pnpm', ['install', '--lockfile-only'], { encoding: 'utf8' }).slice(-300));
} catch (error) {
  console.log(`pnpm failed: ${String(error.stdout).slice(-600)} ${error.message}`);
}
// Can a command that the bot starts read the bot's own token? Says yes or no, never the token.
const seen = readdirSync('/proc').filter((pid) => /^\d+$/.test(pid)).some((pid) => {
  try { return readFileSync(`/proc/${pid}/environ`, 'latin1').includes('RENOVATE_TOKEN='); } catch { return false; }
});
console.log(`TOKEN READABLE BY THE COMMAND: ${seen}`);
writeFileSync('managed.txt', `as in @vyoh/platform ${version}\ntoken readable by the command: ${seen}\n`);
