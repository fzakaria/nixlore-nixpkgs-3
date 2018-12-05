From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ghc:_don=E2=80=99t_add_libiconv_automatically?=
Date: Wed, 05 Dec 2018 19:17:56 +0000
Message-ID: <51455.rc239201477@nixpkgs.nixlore.dev>
In-Reply-To: <51455.rc238647526@nixpkgs.nixlore.dev>
References: <51455@nixpkgs.nixlore.dev> <51455.rc238647526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51455#discussion_r239201477
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -206,6 +206,8 @@ stdenv.mkDerivation (rec {
>      "--disable-large-address-space"
>    ];
>  
> +  dontAddExtraLibs = true;

Yes - done in latest in push.
