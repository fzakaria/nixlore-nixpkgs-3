From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mtail
Date: Sat, 04 Nov 2017 00:03:29 +0000
Message-ID: <31215.rc148915391@nixpkgs.nixlore.dev>
In-Reply-To: <31215.patch.6b7321c42c93@nixpkgs.nixlore.dev>
References: <31215@nixpkgs.nixlore.dev> <31215.patch.6b7321c42c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31215#discussion_r148915391
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoPackage rec {
>    name = "gotools-${version}";
> -  version = "20160519-${stdenv.lib.strings.substring 0 7 rev}";
> -  rev = "9ae4729fba20b3533d829a9c6ba8195b068f2abc";
> +  version = "20170807-${stdenv.lib.strings.substring 0 7 rev}";

Use commit message `gotools: 20160519 -> 20170807"
