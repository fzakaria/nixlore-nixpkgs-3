From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completion support in nix-shell
Date: Sun, 11 Jul 2021 14:10:08 +0000
Message-ID: <26031.c877806546@nixpkgs.nixlore.dev>
In-Reply-To: <26031@nixpkgs.nixlore.dev>
References: <26031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26031#issuecomment-877806546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs supports completion for `nativeBuildInputs` in `shell.nix` files. `nix-shell -p` completions can not be implemented properly in Nixpkgs itself, so here's issue https://github.com/NixOS/nix/issues/4254 and a PR that solves it https://github.com/NixOS/nix/pull/4452.

If completions don't work for you, it's more effective to open a new issue.
