From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: 1.6.35 -> 1.6.36, license v2
Date: Sun, 16 Dec 2018 00:48:18 +0000
Message-ID: <51447.rc241964730@nixpkgs.nixlore.dev>
In-Reply-To: <51447.rc238273523@nixpkgs.nixlore.dev>
References: <51447@nixpkgs.nixlore.dev> <51447.rc238273523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51447#discussion_r241964730
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -25,14 +25,14 @@ in stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ zlib ];
>  
> -  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> +  doCheck = true;

Yes, that's my understanding! :)
