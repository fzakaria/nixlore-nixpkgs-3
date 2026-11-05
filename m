From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Thu, 05 Nov 2026 12:56:51 +0000
Message-ID: <543787.rc4480698849@nixpkgs.nixlore.dev>
In-Reply-To: <543787.rc4143568821@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.rc4143568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4480698849
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105125651.TIBFte5uYGRXayp4-wYwstpeCMiX_hNCIUx3RiWjeWA@z>

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -200,6 +200,11 @@ _logHook() {
>  # were added, stopping if any fails (returns a non-zero exit
>  # code). The hooks for <hookName> are the shell function or variable
>  # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
> +#
> +# Documented in:
> +# - source: `doc/stdenv/stdenv.chapter.md`

Fair, I've settled for file path and the markdown anchor name so it's easier to discover. Is that okay?
