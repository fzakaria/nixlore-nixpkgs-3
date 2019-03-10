From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport hunspell 1.7.0 support from upstream
Date: Sun, 10 Mar 2019 14:36:37 +0000
Message-ID: <57237.rc264041919@nixpkgs.nixlore.dev>
In-Reply-To: <57237.rc264040111@nixpkgs.nixlore.dev>
References: <57237@nixpkgs.nixlore.dev> <57237.rc264040111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57237#discussion_r264041919
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./clean-env.patch
>      ./tramp-detect-wrapped-gvfsd.patch
> +    ./support-hunspell-1.7.0-in-ispell.el.patch  # should drop at next package update

Thanks, I wasn't aware of fetchpatch
