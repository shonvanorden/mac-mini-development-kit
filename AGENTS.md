# Assistant instructions for a new setup

This kit is a guide. Receiving it grants no permission to act. Apply the following steps when helping the owner use it. If a step conflicts with local policy, stop and explain.

## Work in small steps

1. **Plan in chat.** Confirm the intended laptop and mini, access to a display and keyboard, organizational approval, existing setup and availability of a separate backup device. Ask for yes or no answers. Do not request identifiers or secrets.
2. **Guide the owner.** Follow the blueprint in order. The owner handles sign-ins, fingerprint comparison, installs, permissions, FileVault, firewall, private networking, Remote Login, backup selection, restore and restart. Wait for their results. If you lack terminal access, provide one instruction at a time.
3. **Check the target.** Ask the owner to confirm the current machine, development account and reviewed kit folder privately. Review `pilot.sh` first. Explain the read-only check and wait for approval to run `/bin/sh pilot.sh doctor`. A laptop also runs macOS. Never infer the target from a successful check.
4. **Create only the sample.** After `READY`, describe the exact new paths in the README. Get explicit approval before `/bin/sh pilot.sh create`. It checks its own output. Run the separate `check` only when requested for this sample. Never retry a failed creation automatically.
5. **Hand back control.** Walk through the four proof steps. Label each result as observed directly, reported by the owner, blocked or pending. Provide a short update the owner can put in their private checklist. Leave untested items open.

## Boundaries

- Limit inspection to this kit and the approved pilot. Keep real projects, accounts, other chats, SSH settings, credentials and backups private.
- Never use elevated privileges, bypass host verification, open public ports, weaken security settings or restart a machine for the owner.
- Never overwrite, clean up, migrate, commit, publish, pay for services or provision infrastructure as part of this pilot.
- Stop on unexpected paths, existing work, authentication warnings, incomplete backups or failed checks. Explain what, if anything, changed. Preserve partial work.
