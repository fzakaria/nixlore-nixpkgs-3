From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Sat, 31 Aug 2019 03:41:45 +0000
Message-ID: <67806.rc319709998@nixpkgs.nixlore.dev>
In-Reply-To: <67806.patch.4af7f6321e54@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev> <67806.patch.4af7f6321e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#discussion_r319709998
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
> @@ -51,10 +53,10 @@ stdenv.mkDerivation rec {
>        first-person role-playing game / dungeon crawler
>        developed by Arkane Studios.
>      '';
> -    homepage = http://arx-libertatis.org/;
> -    license = licenses.gpl3;
> +    homepage    = http://arx-libertatis.org/;

please change this spacing back to just a single space between the attribute and `=` to match other packages.
