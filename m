From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: IOKit: add impure /usr/lib/libenergytrace.dylib
Date: Tue, 10 Nov 2015 23:03:32 +0000
Message-ID: <10951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10951
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required at least to nix-build '< nixpkgs >' -p go (which doesn't build for other reasons)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10951
base-commit: 4b22a42a2f478c97ae3ae26f5886449a8d87bfcd
