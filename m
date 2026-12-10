From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odfdo: 3.27.3 -> 3.28.1
Date: Thu, 10 Dec 2026 13:28:39 +0000
Message-ID: <594693.r6280723951@nixpkgs.nixlore.dev>
In-Reply-To: <594693@nixpkgs.nixlore.dev>
References: <594693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594693#pullrequestreview-6280723951
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210132839.yB3AePFXhPxjcXnZNubGSTGomIXEMaOAlMPsnI0jsUg@z>

Approved.

Approved

Note that 3.28.0 dropped support for python 3.10.

Checked
- [x] Upstream changes
- [x] Package builds successfully on x86_64 linux: `nix build github:r-ryantm/nixpkgs/a33bd6a81e5904afed81b937b9cf5c4984ed1248#python3Packages.odfdo`
- [x] Diff is version and hashes only

## :white_check_mark: `nixpkgs-review` result for [#594693](https://github.com/NixOS/nixpkgs/pull/594693)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594693`
Commit: [`a33bd6a81e5904afed81b937b9cf5c4984ed1248`](https://github.com/NixOS/nixpkgs/commit/a33bd6a81e5904afed81b937b9cf5c4984ed1248) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a33bd6a81e5904afed81b937b9cf5c4984ed1248..pull/594693/head))
Merge: [`4a932da321487e76fe12004c0fd596bce75b55b2`](https://github.com/NixOS/nixpkgs/commit/4a932da321487e76fe12004c0fd596bce75b55b2)

Logs: https://github.com/daniellaing/nixpkgs-review-gha/actions/runs/48533985240/attempts/1

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.docling-serve
- python314Packages.odfdo
- docling-serve
- python314Packages.odsparsator
- python314Packages.odsgenerator
- python313Packages.docling-serve

Reviewed-by: daniellaing <daniellaing@users.noreply.github.com>
