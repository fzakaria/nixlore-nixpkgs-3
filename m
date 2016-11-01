From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Remove obsolete versions of db
Date: Tue, 01 Nov 2016 03:30:59 +0000
Message-ID: <20046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20046
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #19897 

None of these seem essential, and we generally try to avoid accumulating old versions of things in nixpkgs unless one of our packages can't avoid using them.

I care in particular because we need to patch db to be compatible with LLVM 3.8. The patches are different for each version, upstream is never going to bother patching these old versions, and I don't feel like figuring out the correct patch for each of them.

cc @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20046
base-commit: ecbb932957a92212423eb4fa3ea29ae0ba272ef6
