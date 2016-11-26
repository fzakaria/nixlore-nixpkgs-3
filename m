From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsec: Switch to paxctl-ng.
Date: Sat, 26 Nov 2016 10:33:01 +0000
Message-ID: <20729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20729
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
paxctl doesn't support XATTR flags; only PT flags. paxctl-ng supports both. XATTR flags live in the filesystem; PT flags live in the ELF header.

See [here](https://wiki.gentoo.org/wiki/Hardened/PaX_Quickstart#paxctl-ng) for a guide!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20729
