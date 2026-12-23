From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.10.0 -> 15.10.1
Date: Wed, 23 Dec 2026 18:19:43 +0000
Message-ID: <603050.r6484691821@nixpkgs.nixlore.dev>
In-Reply-To: <603050@nixpkgs.nixlore.dev>
References: <603050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603050#pullrequestreview-6484691821
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Only `version` and the source hash changed (1 file); the `pnpmDeps` hash is still valid.
- [x] Source hash matches a fresh fetch of tag v15.10.1.
- [x] No `.gitattributes` in the tag.
- [x] Built on x86_64-linux with `nix-build` (webpack warnings only).
- [x] `sql-formatter --version` prints `15.10.1`.
- [x] `nixpkgs-review` on x86_64-linux, rebased on master b0447f794 (one run with 2 other bot updates): 3 packages built.

This review was prepared with AI assistance; I checked the result.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
