From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: Hardened kernel flags
Date: Fri, 03 Jan 2020 00:26:12 +0000
Message-ID: <76850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76850
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the Nixpkgs part to a13xp0p0v/kconfig-hardened-check#27.

Quick summary:

We have a standard kernel (`linux_latest` and versioned friends) as well as a hardened kernel (`linux_latest_hardened` and versioned friends). (and some special cases but let's ignore those for the moment).

What I would like this issue to be is a discussion about the flags tested for in @a13xp0p0v's tool.
He has shown willingness to help us out, so we should take advantage of this opportunity and review what we currently have.

Our standard kernel options can be found here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix

The hardened kernel config is applied on top of the above:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/hardened-config.nix

I am trying to think of potentially interested parties, pardon my ping if this does not concern you (unsubscribe from this issue on the right):

@joachifm @fpletz @Ericson2314 @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76850
