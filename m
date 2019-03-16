From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix SHA256 used by fetchFromGitHub
Date: Sat, 16 Mar 2019 02:24:49 +0000
Message-ID: <57737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57737
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I broke the build with a sha256 obtained from sha256sum like other noobs before me.
No idea how ever built. TIL about nix-prefetch-url.

###### Things done

Fixed the build, tested both with and without the fix with `nix-env -f $PWD/default.nix -i junkie`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57737
base-commit: 17a2e7329b5045d20ccb0b7c8a07b5602be3dae1
