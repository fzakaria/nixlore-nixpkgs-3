From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pool not being exported properly when using ZFS
Date: Sun, 02 Apr 2017 06:27:51 +0000
Message-ID: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am running ZFS on root and i'm sharing a pool dual-booting between NixOS and arch. Whenever I go from NixOS to arch I get a failed boot and i'm told the pool wasn't exported properly.

### Steps to reproduce

Share a ZFS pool between Nix and Arch.

## Technical details

* System: (NixOS: nix-env (Nix) 1.11.8 )
* ZFS version:  0.6.5.9-1
* spl version:   0.6.5.9-1
* Arch linux:    4.10.6-1-ARCH x86_64

Thought the problem might be that I didn't have the same hostid between the two installs so I set them to be the same. Even with them set the same the pool won't import going from NixOS to Arch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24556
