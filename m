From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some dead links
Date: Tue, 15 Jan 2019 19:43:41 +0000
Message-ID: <53992.rc248036813@nixpkgs.nixlore.dev>
In-Reply-To: <53992.rc248019806@nixpkgs.nixlore.dev>
References: <53992@nixpkgs.nixlore.dev> <53992.rc248019806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53992#discussion_r248036813
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnujump/default.nix b/pkgs/games/gnujump/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with stdenv.lib; {
> -    homepage = "https://jump.gnu.sinusoid.es/";

(I do not have a strong opinion about this, it's just an url. just tell me if I have to remove that commit)
