From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdo: 0.5.3 -> 0.5.5
Date: Fri, 03 Mar 2017 22:17:55 +0000
Message-ID: <23415.rc104253972@nixpkgs.nixlore.dev>
In-Reply-To: <23415.patch.5c6bc0f60b29@nixpkgs.nixlore.dev>
References: <23415@nixpkgs.nixlore.dev> <23415.patch.5c6bc0f60b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23415#discussion_r104253972
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xdo/default.nix b/pkgs/tools/misc/xdo/default.nix
> @@ -2,24 +2,24 @@
> [...]
> +   meta = with stdenv.lib; {
>       description = "Small X utility to perform elementary actions on windows";
> -     inherit (src.meta) homepage;
> -     maintainers = [ stdenv.lib.maintainers.meisternu ];
> -     license = stdenv.lib.licenses.bsd2;
> -     platforms = stdenv.lib.platforms.linux;
> +     homepage = "https://github.com/baskerville/xdo";
> +     maintainers = maintainers.meisternu;

`maintainers` is best left as a list, imo.
