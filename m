From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.9.0 -> 1.9.1 [19.09]
Date: Mon, 07 Oct 2019 21:25:02 +0000
Message-ID: <70657.rc332243898@nixpkgs.nixlore.dev>
In-Reply-To: <70657.patch.845dc3f8e513@nixpkgs.nixlore.dev>
References: <70657@nixpkgs.nixlore.dev> <70657.patch.845dc3f8e513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70657#discussion_r332243898
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/babeld/default.nix b/pkgs/tools/networking/babeld/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "babeld-1.9.0";
> +  name = "babeld-1.9.1";

would like to see `pname` and `version` be used, but it's a backport, so I think this is alright. Just wanted to make a note, but don't change it, unless someone else feels more strongly about it :)
