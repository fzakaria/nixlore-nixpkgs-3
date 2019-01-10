From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: fix build
Date: Thu, 10 Jan 2019 02:28:15 +0000
Message-ID: <53722.rc246618781@nixpkgs.nixlore.dev>
In-Reply-To: <53722.patch.d50dacbf80f4@nixpkgs.nixlore.dev>
References: <53722@nixpkgs.nixlore.dev> <53722.patch.d50dacbf80f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53722#discussion_r246618781
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termbox/default.nix b/pkgs/development/libraries/termbox/default.nix
> @@ -9,7 +9,16 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>      sha256 = "08yqxzb8fny8806p7x8a6f3phhlbfqdd7dhkv25calswj7w1ssvs";
>    };
> +
> +  patches = [

Comment  perhaps :smile:
