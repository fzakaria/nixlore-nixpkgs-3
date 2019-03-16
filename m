From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update xhyve to tip of master
Date: Sat, 16 Mar 2019 16:16:17 +0000
Message-ID: <55856.rc266206513@nixpkgs.nixlore.dev>
In-Reply-To: <55856.rc262217294@nixpkgs.nixlore.dev>
References: <55856@nixpkgs.nixlore.dev> <55856.rc262217294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55856#discussion_r266206513
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xhyve/default.nix b/pkgs/applications/virtualization/xhyve/default.nix
> @@ -1,15 +1,15 @@
> -{ stdenv, lib, fetchurl, Hypervisor, vmnet, xpc, libobjc }:
> +{ stdenv, lib, fetchurl, Hypervisor, vmnet, xpc, libobjc, zlib }:
>  
>  stdenv.mkDerivation rec {
>    name    = "xhyve-${version}";
> -  version = "1f1dbe305";
> +  version = "1dd9a5165";

@jsamsa Mind fixing this? :-)
