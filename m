From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some dead links
Date: Tue, 15 Jan 2019 18:55:59 +0000
Message-ID: <53992.rc248019806@nixpkgs.nixlore.dev>
In-Reply-To: <53992.patch.6305f70dad01@nixpkgs.nixlore.dev>
References: <53992@nixpkgs.nixlore.dev> <53992.patch.6305f70dad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53992#discussion_r248019806
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnujump/default.nix b/pkgs/games/gnujump/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with stdenv.lib; {
> -    homepage = "https://jump.gnu.sinusoid.es/";

`"https://jump.gnu.sinusoid.es/"` works perfectly well
