From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtubeuploader: 1.25.5 -> 1.26.0
Date: Wed, 23 Dec 2026 18:23:21 +0000
Message-ID: <605850.r6484752828@nixpkgs.nixlore.dev>
In-Reply-To: <605850@nixpkgs.nixlore.dev>
References: <605850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605850#pullrequestreview-6484752828
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Only `version` and the source hash changed (1 file); `vendorHash` is still valid.
- [x] Source hash matches a fresh fetch of tag v1.26.0.
- [x] No `.gitattributes` in the tag.
- [x] Built on x86_64-linux with `nix-build`; the package tests pass.
- [x] `youtubeuploader -version` prints `Youtubeuploader version: 1.26.0` (versionCheckHook passes).
- [x] `nixpkgs-review` on x86_64-linux, rebased on master b0447f794 (one run with 2 other bot updates): 3 packages built.

This review was prepared with AI assistance; I checked the result.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
