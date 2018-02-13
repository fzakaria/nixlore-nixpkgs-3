From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.10 -> 0.9.11
Date: Tue, 13 Feb 2018 22:48:11 +0000
Message-ID: <34920.rc168027847@nixpkgs.nixlore.dev>
In-Reply-To: <34920.patch.82be9859d143@nixpkgs.nixlore.dev>
References: <34920@nixpkgs.nixlore.dev> <34920.patch.82be9859d143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34920#discussion_r168027847
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/smenu/default.nix b/pkgs/tools/misc/smenu/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, ncurses }:
>  
>  stdenv.mkDerivation rec {
> -  version = "v0.9.10";
> +  version = "v0.9.11";

Consider fixing the version string as well.
