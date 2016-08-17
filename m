From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need a Nix 1.11 maintenance release before 16.09
Date: Wed, 17 Aug 2016 18:02:02 +0000
Message-ID: <17804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17804
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nix/issues/977 was a pretty annoying bug which @shlevy fixed and pushed https://github.com/NixOS/nix/commit/66151dc154ea6f3f3c2ffb9e41afe1526d35f4f0  to the `1.11-maintenance` branch.

We need a version bump on that branch so that we can merge it into `nixpkgs` before 16.09 to avoid having that bug in stable.

cc @edolstra @shlevy @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17804
