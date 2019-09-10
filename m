From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: remove
Date: Tue, 10 Sep 2019 14:55:48 +0000
Message-ID: <68416.rc322793258@nixpkgs.nixlore.dev>
In-Reply-To: <68416.patch.da7886c94054@nixpkgs.nixlore.dev>
References: <68416@nixpkgs.nixlore.dev> <68416.patch.da7886c94054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68416#discussion_r322793258
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/default.nix b/pkgs/development/libraries/xapian/default.nix
> @@ -37,7 +37,5 @@ let
>      };
>    };
>  in {
> -  # xapian-ruby needs 1.2.22 as of 2017-05-06
> -  xapian_1_2_22 = generic "1.2.22" "0zsji22n0s7cdnbgj0kpil05a6bgm5cfv0mvx12d8ydg7z58g6r6";

does this need an alias also?
