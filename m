From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome-unwrapped: install completions
Date: Wed, 30 Dec 2026 01:03:41 +0000
Message-ID: <609219.c8205576139@nixpkgs.nixlore.dev>
In-Reply-To: <609219@nixpkgs.nixlore.dev>
References: <609219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609219#issuecomment-8205576139
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels like it should instead be related to https://github.com/kybe236/nixpkgs/blob/10fc0c229c2bff62c387a885b1f3daa8944dd6cd/nixos/modules/services/audio/navidrome.nix#L179 instead since this won't have the right config or user, right?

That would require patching the completion script, since `navidrome` is hardcoded. Besides, some users might want to use the package without the NixOS module.
