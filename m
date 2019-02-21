From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luajit, lmdb: cross-compilation fixes
Date: Thu, 21 Feb 2019 11:17:03 +0000
Message-ID: <56143.rc258883976@nixpkgs.nixlore.dev>
In-Reply-To: <56143.rc258874978@nixpkgs.nixlore.dev>
References: <56143@nixpkgs.nixlore.dev> <56143.rc258874978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56143#discussion_r258883976
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
> @@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "out" "dev" ];
>  
> -  makeFlags = [ "prefix=$(out)" "CC=cc" ]

Yes, that's certainly nicer :ballot_box_with_check:
