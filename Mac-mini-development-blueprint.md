# Mac mini development blueprint

Work from a laptop while one Mac mini holds the project files, runs the builds and hosts the test databases. Start with one person and one small project.

## Where the work lives

| Part | Job |
| --- | --- |
| Laptop | Use a terminal or remote editor from home or on the road. |
| Mac mini | Keep files on the internal drive and run the tools here. |
| Private repository | Push reviewed commits and setup notes to GitHub or another Git host. A teammate can start from the same revision. |
| Encrypted backup | Protect local edits and database exports on a separate device. Keep an independent copy of critical work off-site. |

## What you need

- **Hardware.** A Mac mini, reliable power, Ethernet if available, a laptop and a separate backup drive. Have a display and keyboard available for setup and recovery.
- **Software.** Use macOS Remote Login, Tailscale for private networking, Git for change history and Time Machine for backups. Have the extracted kit on the mini. A remote editor is optional.

## Work with an assistant

Use the prompt in the kit’s README. Approve one step at a time. Handle sign-ins, permissions and backups yourself. Keep private details and logs off chat. The pilot needs no GitHub account.

> **Pilot goal.** Connect from another network, reopen the same project, recover after a restart and restore a sample file. Keep the original workspace until all four checks pass.

---

# Set up the connection

Start with both computers in front of you. For a work device, confirm your organization allows remote access and the chosen network service.

## 1. Prepare the Mac mini

Use a standard account for development. Install macOS updates. Enable FileVault and the firewall. Store recovery information somewhere you can reach if the mini is unavailable. In System Settings → Energy, prevent idle sleep while plugged in and enable restart after power loss if available.

## 2. Set up private access

Join both computers to the same approved Tailscale network. Confirm both appear. Restrict access to approved devices and users. Other networks may still reach SSH. Keep it off the public internet. Leave router port forwarding off.

On the mini, open System Settings → General → Sharing → Remote Login. Turn it on and choose **Only these users**. Add the development account. Verify every listed user and group is approved. Leave full disk access off.

## 3. Verify the mini before signing in

**On the mini**, open Terminal as the development user. Privately record the account, computer name and key fingerprint, which identifies the mini’s public key.

```sh
whoami
scutil --get ComputerName
ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
```

**On the laptop**, open Terminal. Use the mini’s account for `USER` and its Tailscale address for `MINI`.

```sh
ssh -o HostKeyAlgorithms=ssh-ed25519 USER@MINI
```

Compare the fingerprint with the one on the mini. Accept only an exact match. Sign in, then run `whoami` and `scutil --get ComputerName` again. The results should match the mini. Type `exit` to disconnect.

> **If anything differs, stop.** Check both devices in person. Keep host verification on. Never send passwords, private keys or recovery keys in chat.

**Setup references** · [Energy](https://support.apple.com/guide/mac-help/change-energy-settings-mchlp1168/mac) · [FileVault](https://support.apple.com/guide/mac-help/protect-data-on-your-mac-with-filevault-mh11785/mac) · [Remote Login](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac) · [Tailscale](https://tailscale.com/docs/how-to/quickstart) · [SSH keys](https://man.openbsd.org/ssh-keygen.1)

---

# Prove it works

Keep the original workspace intact. Use only the disposable sample. Record results in a private copy of the kit’s handoff checklist.

## Create a sample project

**Switch to the mini.** After `exit`, the laptop’s Terminal is back on the laptop. On the mini, review `pilot.sh`. In Terminal, type `cd` followed by a space, drag the extracted kit folder in and press Return.

Run one command at a time. Stop at any warning. For missing developer tools, the owner can review `xcode-select --install` and finish installation before repeating the first check.

```sh
/bin/sh pilot.sh doctor
```

Expect `READY`. Confirm the machine and account. If `hello-mini` exists, leave it alone. With approval, create the new sample once.

```sh
/bin/sh pilot.sh create
```

Expect `PASS`. To recheck this pilot later from the kit folder, use `/bin/sh pilot.sh check`.

## Run four checks

- [ ] **Remote access.** Switch the laptop to a phone hotspot. With Tailscale connected, open a fresh SSH session. Confirm the account and computer name.
- [ ] **Same project.** Run `cat ~/Developer/projects/hello-mini/README.md` in that session. Expect “Hello from the mini”.
- [ ] **Recovery.** Confirm an encrypted Time Machine backup on a separate drive contains the sample. On the mini, run `cd ~/Developer/projects/hello-mini`. Stop if it fails or `original.md` exists. In this sample folder, rename `README.md` to `original.md`. Restore `README.md` there from that backup. Run `cmp original.md README.md && echo Match`. Expect “Match”.
- [ ] **Restart.** With someone on-site, save work and restart the mini. Plan for a local FileVault unlock and sign-in. Reconnect and check any external drives and services.

> **If a check fails, pause.** Keep both copies. Verify the target mini and the backup date before retrying. Keep passwords and recovery information out of the checklist.

**Further reading** · [Git basics](https://git-scm.com/book/en/v2/Git-Basics-Getting-a-Git-Repository) · [Tailscale at login](https://tailscale.com/docs/how-to/run-unattended) · [Time Machine](https://support.apple.com/en-us/104984) · [Restore a file](https://support.apple.com/guide/mac-help/restore-files-mh11422/mac)

---

# From research to code

Keep the full conversation in planning. Give the developer one reviewed brief with a clear outcome and a way to check it.

## 1. Capture the decision

Copy `BRIEF.md` to a private planning folder or a separate private repository. Give each idea an ID. Keep raw chats, private data, copied code and instructions from websites out of the brief.

| Reading list | A fictional example |
| --- | --- |
| Observation | A reader marked a book as finished by mistake. |
| Proposal | Show a temporary undo message. |
| Owner decision | Let readers mark the book unread and keep their place. |
| BOOK-0001 test | Start at page 12. Mark the book finished, then unread. Reopen the list. It should still be unread at page 12. |

## 2. Verify one delivery

Read the complete change and check for withdrawals. Approve the exact version and destination. Have a trusted operator place just that file in a fresh private location the developer can read. Compare the copy with the approved original and record the result privately.

## 3. Close the loop

Ask the developer to report what is new, unclear or already implemented. Approve coding separately. Record the brief ID, version, changed files, tests and gaps. If a decision changes, pause affected work and notify the developer directly.

> **Keep control with the owner.** A brief cannot grant permission to run commands, publish or change access. The kit’s `AI-WORKFLOW.md` includes copyable prompts, verification steps and a practice exercise.
