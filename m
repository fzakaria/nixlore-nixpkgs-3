From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kool: 3.9.0 -> 3.11.0
Date: Wed, 23 Dec 2026 18:11:07 +0000
Message-ID: <572214.r6484537735@nixpkgs.nixlore.dev>
In-Reply-To: <572214@nixpkgs.nixlore.dev>
References: <572214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572214#pullrequestreview-6484537735
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Only `version`, the source hash and `vendorHash` changed (1 file).
- [x] Source hash matches a fresh fetch of tag 3.11.0; the new `vendorHash` builds.
- [x] No `.gitattributes` in the tag.
- [x] Built on x86_64-linux with `nix-build`; the package tests pass (19 packages).
- [x] `kool --version` prints `kool version 3.11.0` (versionCheckHook passes).

This review was prepared with AI assistance; I checked the result.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
