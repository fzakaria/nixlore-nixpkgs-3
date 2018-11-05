From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 23:24:57 +0000
Message-ID: <49769.rc230951969@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.b6f86df64a7f@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.b6f86df64a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230951969
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookworm/default.nix b/pkgs/applications/office/bookworm/default.nix
> @@ -3,9 +3,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "bookworm";
> -  version = "4f7b118281667d22f1b3205edf0b775341fa49cb";
> -
> -  name = "${pname}-2018-10-21";
> +  version = "unstable-2018-10-21";

the value of the old version needs to be moved into the `fetchFromGitHub` `rev`.
