From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Fri, 30 Sep 2016 12:45:14 +0000
Message-ID: <18985.rc81331471@nixpkgs.nixlore.dev>
In-Reply-To: <18985.patch.9c3852538c52@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev> <18985.patch.9c3852538c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#discussion_r81331471
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -85,13 +85,14 @@ stdenv.mkDerivation {
>       done
>  
>       siteStart="$out/share/emacs/site-lisp/site-start.el"
> +     siteStartByteCompiled="$siteStart"c

trailing `c`
