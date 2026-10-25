From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 11:37:33 +0000
Message-ID: <576743.rc4370701309@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.f9bc18d0aec1@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.f9bc18d0aec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370701309
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025113733.WkjEgRiTnuRxJAP8WpPjqS5tppGg3ahJPEJHQXXiO8E@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  makeBinaryWrapper,
> +  stdenv,
> +  helix,
> +  mitos-unwrapped,
> +  removeReferencesTo,
> +  tree-sitter,
> +  python3,
> +  pkgs,

No arg to overwrite grammars?
