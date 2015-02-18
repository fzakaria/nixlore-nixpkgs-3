From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writeTextFile: Use passAsFile if available
Date: Wed, 18 Feb 2015 00:14:10 +0000
Message-ID: <6411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6411
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will work once we get https://github.com/NixOS/nix/commit/bd9106415099b32a51f66be886d18271e65ac9dd in our nixUnstable.

Since we don't have that yet, this code is untested :grin:. Please eyeball @lethalman @edolstra.

I believe this will cause quite a serious rebuild, shame we can't use a fixed-output derivation for files with known content...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6411
base-commit: cebe937b1e58625cc69e6c17463badcc3d353524
