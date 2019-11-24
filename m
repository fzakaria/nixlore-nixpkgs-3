From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] compilers, binutils: Add version and pname
Date: Sun, 24 Nov 2019 20:10:38 +0000
Message-ID: <74065.rc349943996@nixpkgs.nixlore.dev>
In-Reply-To: <74065.patch.234446a447e9@nixpkgs.nixlore.dev>
References: <74065@nixpkgs.nixlore.dev> <74065.patch.234446a447e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74065#discussion_r349943996
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -24,6 +24,7 @@ in
>  
>  stdenv.mkDerivation {
>    name = targetPrefix + basename;

~~pname?~~

edit: I reviewed commit by commit again...
