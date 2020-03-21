From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gajim: Emoji picker look broken on Pantheon Desktop
Date: Sat, 21 Mar 2020 05:09:03 +0000
Message-ID: <83053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83053
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
![Screenshot from 2020-03-21 05-42-43](https://user-images.githubusercontent.com/91113/77219839-db9c8f80-6b39-11ea-9547-8e3a8215fa25.png)

@worldofpeace have you seen something like that already?

**To Reproduce**
Steps to reproduce the behavior:
0. open gajim
1. join chat room
2. click emoji picker

**Expected behavior**
the dialog should have a solid background, not transparent

**Additional context**
Find my whole config here: https://github.com/davidak/nixos-config/blob/0b49d91fc42270dda8eaacc13b89ef20174182a3/machines/thinkpad_X230/configuration.nix

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2196.00115f2f9c7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.09.2284.bf7c0f0461e, nixos-hardware, nixos-unstable-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gajim
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83053
