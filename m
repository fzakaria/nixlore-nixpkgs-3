From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: adding optional gtk ui
Date: Sun, 30 Sep 2018 03:07:29 +0000
Message-ID: <47543.rc221446120@nixpkgs.nixlore.dev>
In-Reply-To: <47543.rc221445605@nixpkgs.nixlore.dev>
References: <47543@nixpkgs.nixlore.dev> <47543.rc221445605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47543#discussion_r221446120
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
> @@ -10,7 +16,7 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
> -    scons zlib SDL lua5_1
> +    scons zlib SDL lua5_1 enableGtk gtk2

:+1: excellent, didn't know about that
