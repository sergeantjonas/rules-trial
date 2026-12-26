// How the bot would be set up in `platform`, for the trial repo only.
module.exports = {
  platform: 'github',
  repositories: [process.env.TRIAL_REPO],
  onboarding: false,
  requireConfig: 'ignored',
  allowedCommands: ['^node /updates/update\\.mjs [0-9.]+$'],
  extends: ['config:recommended', ':semanticCommitTypeAll(chore)', ':semanticCommitScopeDisabled'],
  dependencyDashboard: false,
  minimumReleaseAge: '3 days',
  internalChecksFilter: 'strict',
  prHourlyLimit: 0,
  prConcurrentLimit: 0,
  // Needs the right to change workflows, which this bot does not have.
  'github-actions': { enabled: false },
  packageRules: [
    { matchUpdateTypes: ['minor', 'patch'], groupName: 'libraries' },
    // Only together with @vyoh/server, which asks for one exact version.
    { matchPackageNames: ['drizzle-orm', 'drizzle-kit'], enabled: false },
    {
      matchPackageNames: ['@vyoh/**'],
      groupName: 'platform',
      minimumReleaseAge: null,
      postUpgradeTasks: {
        commands: ['node /updates/update.mjs {{{newVersion}}}'],
        fileFilters: ['package.json', 'pnpm-lock.yaml', 'contract.json', 'managed.txt'],
        executionMode: 'branch',
      },
    },
  ],
};
