From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Merge pure-darwin stdenv
Date: Tue, 16 Jun 2015 22:17:08 +0000
Message-ID: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains _only_ the new darwin stdenv, which is totally pure, and fixes for packages that are used during the bootstrapping process. This causes **lots of breakages**.

I'm hoping to merge this branch because it will be easier than keeping pure-darwin's PR up to date, and it's the first step to getting truly pure development on darwin going.

I have several hundred packages' worth of fixes that are ready to be cherry-picked from pure-darwin once this is in master.

Thanks to @copumpkin for doing essentially all of this. I took care of updating it for llvm 3.6.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8363
base-commit: 5e63669520dc1ac22a16ddd7fef468f38ca0b221
