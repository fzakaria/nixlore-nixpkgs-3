From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Mon, 21 Dec 2026 12:12:01 +0000
Message-ID: <570118.c7911582535@nixpkgs.nixlore.dev>
In-Reply-To: <570118@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#issuecomment-7911582535
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221121201.J3TK6T2e6mrvPCrpMIqSW9Pg_6RDAtfgnjwMKZdYiYE@z>

Updated to `v1.5.0` and rebased onto `master`, @zendo:

- Aligned with upstream's `package.nix` (Rune deps, `postFixup` rpath, `data/plugins`, `passthru.fileChooserPortal` / `passthru.fileManagerService`).
- Dropped the three test patches and set `doCheck = false`.
- Kept nixpkgs requirements (`fetchFromGitHub`, `cargoHash`, `squashfs-tools`, `meta.changelog` via `finalAttrs.src.tag`, `updateScript`).

@sheeeng, the PR keeps the two-commit history and `finalAttrs.src.tag` changelog. Could you take another look when you have time?
