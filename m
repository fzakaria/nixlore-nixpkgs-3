From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Fix names (use date instead of revs) and update pkgs
Date: Mon, 16 Feb 2015 23:25:46 +0000
Message-ID: <6376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6376
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, please see, that it's not a good idea to use rev is a part of the name (as version). See https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58805580. Use date of the commit (the pkg's one, not nixpkgs's one) insted.

@iElectric there are some pkgs in `python-packages`. Maybe I'll fix them too?
@lethalman there are some pkgs in `go-packages`. Maybe I'll fix them too? :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6376
base-commit: c21991d478e9b81fdbc9fb460ee4ed6443c1f5ed
