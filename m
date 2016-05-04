From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multi architecture ISO
Date: Wed, 04 May 2016 05:38:05 +0000
Message-ID: <15206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15206
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm just leaving this here as a reminder for me. Basically, Arch Linux is able to publish ISOs that run on both 64 and 32 bit modes. It should be possible with NixOS using Syslinux's ifcpu64.c32. Getting it to work with EFI should be fairly straightforward as well using the EFI standard directory structure.

It will probably increase ISO sizes by as much as double but it be able to remain under 1GB for nixos-minimal. In addition, we won't have to serve two architectures.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15206
