From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixed-output syntax for NIX_PATH entries
Date: Wed, 22 Nov 2017 15:09:35 +0000
Message-ID: <31939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31939
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I can do something like `NIX_PATH=nixpkgs=https://url/to/tarball.tar.gz` and it gets treated like a `builtins.fetchTarball https://url/to/tarball.tar.gz` but it would be nice if I could get proper fixed-output behavior there (and in .nix-channels) so we don't have to rely on the Nix time-based caching mechanism.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31939
