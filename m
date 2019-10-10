From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Thu, 10 Oct 2019 17:02:45 +0000
Message-ID: <67806.rc333633641@nixpkgs.nixlore.dev>
In-Reply-To: <67806.rc319709998@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev> <67806.rc319709998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#discussion_r333633641
X-GitHub-Login: rnhmjoj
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

I reverted the changes since I received no reply. Hope we can merge this and backport it to 19.09 soon.
