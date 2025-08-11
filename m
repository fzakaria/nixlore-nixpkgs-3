From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Mon, 11 Aug 2025 23:04:44 +0000
Message-ID: <432526.rc2268189448@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2268189448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250811230444.Jqet-Kb3zj5bSxN3eL5g8PN9C2AnSppypLvgtfsFgag@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  doxygen,
> +  gz-cmake,
> +  python3Full,
> +  gz-utils,
> +  gz-math,
> +}:
> +
> +stdenv.mkDerivation rec {

Use `finalAttrs`
