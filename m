From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Wed, 03 Jun 2020 10:04:26 +0000
Message-ID: <88012.rc434454659@nixpkgs.nixlore.dev>
In-Reply-To: <88012.rc433515142@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.rc433515142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r434454659
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> +{ stdenv, lib, fetchgit, makeDesktopItem, pkgconfig, makeWrapper
> +# Build
> +, python2, autoconf213, yasm, perl, ccache
> +, unzip, gnome2, gnum4
> +
> +# Runtime

I am unsure. I still want to organize the derivation needed like this instead of just putting them in any order. If I keep this organization but remove the comments, this would make less sense. I think those comments aren't harmful anyway, removing them don't give any special benefit.
