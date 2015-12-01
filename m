From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptsetup doesn't label filesystem
Date: Tue, 01 Dec 2015 14:02:16 +0000
Message-ID: <11387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11387
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using filesystem.encrypted.\* there doesn't seem to be way to lable the resulting block device create by cryptsetup luksOpen in [encrypted-devices.nix:66](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/encrypted-devices.nix) when I try to call cryptsetup luksOpen in unstable without a label as an argument it fails with
`Command requires device and mapped name as arguments.`.
I can't get any configuration of filesystem.encrypted.\* to mount my encrypted devices on boot, and I believe this is the cause of it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11387
