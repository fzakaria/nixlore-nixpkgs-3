From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-prefetch-*: print fetched revision
Date: Wed, 11 Jun 2014 12:49:35 +0000
Message-ID: <2899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2899
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-git already did (though I had to fix a bug to make it work with explicit specified refs) this,
and I think it's useful if you leave out the REV and want to know what HEAD currenlty is. This PR implements the
feature for the rest of the prefetch scripts (bzr, hg, svn).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2899
base-commit: 9b899d860065763454a3fcef79dbe15d06f3842b
