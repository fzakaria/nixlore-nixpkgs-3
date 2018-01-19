From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apparmor: updating utilities to fresh python
Date: Fri, 19 Jan 2018 17:44:49 +0000
Message-ID: <34049.rc162687273@nixpkgs.nixlore.dev>
In-Reply-To: <34049.patch.387f40824fcf@nixpkgs.nixlore.dev>
References: <34049@nixpkgs.nixlore.dev> <34049.patch.387f40824fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34049#discussion_r162687273
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -2,13 +2,16 @@
>  , pkgconfig, which
>  , flex, bison
>  , linuxHeaders ? stdenv.cc.libc.linuxHeaders
> -, pythonPackages
> +, python3Packages

just pass in `python3`
