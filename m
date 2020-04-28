From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoPackage: use $out instead of $bin
Date: Tue, 28 Apr 2020 09:45:23 +0000
Message-ID: <85535.rc416478245@nixpkgs.nixlore.dev>
In-Reply-To: <85535.patch.b5dc07a4b471@nixpkgs.nixlore.dev>
References: <85535@nixpkgs.nixlore.dev> <85535.patch.b5dc07a4b471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85535#discussion_r416478245
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uchiwa/default.nix b/pkgs/servers/monitoring/uchiwa/default.nix
> @@ -37,7 +37,7 @@ in stdenv.mkDerivation {
>  
>    buildCommand = ''
>      mkdir -p $out/bin $out/public

?
