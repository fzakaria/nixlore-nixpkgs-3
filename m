From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apulse doesnt work w/ skype
Date: Sun, 13 Mar 2016 17:54:21 +0000
Message-ID: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
```
$ uname -a
Linux $hostname 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 20
$ nixos-version
16.09pre78286.0bf8a1a (Emu)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre78286.0bf8a1a"
```
## Describe your issue here

Skype started with `apulse skype` with pulseaudio disabled doesn't output sound.
### Expected result

Skype plays sounds, eg. notification sounds and voice calls, or the test sound in the configuration window.
### Actual result

Skype is entirely silent.
### Steps to reproduce
1. Install nixos without pulseaudio, maybe just with openbox or something.
2. Install apulse and skype
3. Run `apulse skype`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13895
