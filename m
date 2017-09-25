From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: fix build for gcc6
Date: Mon, 25 Sep 2017 21:22:34 +0000
Message-ID: <29740.rc140902475@nixpkgs.nixlore.dev>
In-Reply-To: <29740.rc140892274@nixpkgs.nixlore.dev>
References: <29740@nixpkgs.nixlore.dev> <29740.rc140892274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29740#discussion_r140902475
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -41,8 +41,14 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  patchPhase = ''

OK, updated
