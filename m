From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Sun, 26 Aug 2018 10:56:03 +0000
Message-ID: <45642.rc212821930@nixpkgs.nixlore.dev>
In-Reply-To: <45642.patch.df4696cf2d60@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev> <45642.patch.df4696cf2d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#discussion_r212821930
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
> @@ -26,8 +26,9 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with stdenv.lib; {
> -    homepage = http://mdocml.bsd.lv/;
> +    homepage = http://mandoc.bsd.lv/;
>      description = "suite of tools compiling mdoc and man";
> +    downloadPage = "http://mandoc.bsd.lv/snapshots/";
>      license = licenses.bsd3;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ ramkromberg ];

Do you want to add yourself as maintainer instead?
