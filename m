From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft teams: while calling, teams fallbacks on ALSA plugin back-end which butchers the output
Date: Fri, 17 Apr 2020 16:00:58 +0000
Message-ID: <85449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When calling somebody using Microsoft Teams, it seems that the softwares fallback on ALSA plugin, which makes the audio output butchered (hearing noises when someone's talking, but unable to understand what this person is saying).

**To Reproduce**

Steps to reproduce the behavior:
1. Install teams (require an Office 365 accounts)
2. Call somebody

**Expected behavior**
It should use the PulseAudio backend during calls.

**Additional context**
I'm using Sway as my window manager (thus, running on wayland).

**Notify maintainers**

 - Microsoft Teams package maintainer: @liff 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.3, NixOS, 20.09pre221322.8686922e68d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221322.8686922e68d"`
 - channels(ely): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85449
