From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] do-agent: 3.18.18 -> 3.18.19
Date: Wed, 23 Dec 2026 18:02:04 +0000
Message-ID: <606187.c8003216454@nixpkgs.nixlore.dev>
In-Reply-To: <606187@nixpkgs.nixlore.dev>
References: <606187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606187#issuecomment-8003216454
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Only `version` and the source hash changed (1 file).
- [x] Source hash matches a fresh fetch of tag 3.18.19.
- [x] No `.gitattributes` in the tag, so the archive hash is stable.
- [x] Built on x86_64-linux with `nix-build`.
- [x] `do-agent --version` prints `Version: 3.18.19` (versionCheckHook passes).

This review was prepared with AI assistance; I checked the result.

@NixOS/nixpkgs-merge-bot merge
