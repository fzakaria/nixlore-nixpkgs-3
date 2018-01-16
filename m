From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_queue: 1.0.2 -> 1.0.3
Date: Tue, 16 Jan 2018 08:59:13 +0000
Message-ID: <33887.rc161692590@nixpkgs.nixlore.dev>
In-Reply-To: <33887.patch.2ee7fcc30d6c@nixpkgs.nixlore.dev>
References: <33887@nixpkgs.nixlore.dev> <33887.patch.2ee7fcc30d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33887#discussion_r161692590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnetfilter_queue/default.nix b/pkgs/development/libraries/libnetfilter_queue/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl, pkgconfig, libmnl, libnfnetlink }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libnetfilter_queue-1.0.2";
> +  name = "libnetfilter_queue-1.0.3";
>  
>    src = fetchurl {
>      url = "ftp://ftp.netfilter.org/pub/libnetfilter_queue/${name}.tar.bz2";

the https download link seems more appropriate `https://www.netfilter.org/projects/libnetfilter_queue/files/libnetfilter_queue-1.0.3.tar.bz2` to me.
