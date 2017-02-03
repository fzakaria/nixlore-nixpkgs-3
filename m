From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 41.0.2353.56 -> 42.0.2393.517
Date: Fri, 03 Feb 2017 00:59:31 +0000
Message-ID: <22391.rc99257900@nixpkgs.nixlore.dev>
In-Reply-To: <22391.patch.55e85a162ae5@nixpkgs.nixlore.dev>
References: <22391@nixpkgs.nixlore.dev> <22391.patch.55e85a162ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22391#discussion_r99257900
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
> @@ -94,7 +96,7 @@ in stdenv.mkDerivation {
>      else if stdenv.system == "x86_64-linux" then
>        fetchurl {
>          url = "${mirror}/${version}/linux/opera-stable_${version}_amd64.deb";
> -        sha256 = "1f3slbydxkk15banjbm7d8602l3vxy834ijsdqpyj0ckc5mw0g9y";
> +        sha256 = "04yklvxprl7kcnl43fmvk1qfj5ifvivj715n26ylzcf29pvcy1mp";

I expect the checksum for `i686` would need to change as well?
