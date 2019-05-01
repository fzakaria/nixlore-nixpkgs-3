From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM GTK greeter doesn't switch to greeter VT
Date: Wed, 01 May 2019 16:26:35 +0000
Message-ID: <60651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60651
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setup: Thinkpad X230 with no external display

I'm not able to reactivate the screen to login.

I tried moving finger on touchpad, clicking touchpad, hitting many buttons on keyboard including power button...

You hopefully find hints in the log at around 17:30 to 18:00. Then i pressed the ALT key and screen went on.

[syslog_today.txt](https://github.com/NixOS/nixpkgs/files/3135165/syslog_today.txt)

@worldofpeace 

### Steps to reproduce

0. leave computer running and go away for some time
1. session get's locked
2. i'm not able to unlock. the screen remains dark but i can ping the system, so it seems running

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b, nixos-hardware, nixos-unstable-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60651
