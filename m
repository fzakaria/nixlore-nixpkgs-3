From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 02:13:03 +0000
Message-ID: <51588.rc239307567@nixpkgs.nixlore.dev>
In-Reply-To: <51588.r182058726@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev> <51588.r182058726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239307567
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cutelyst/default.nix b/pkgs/development/libraries/cutelyst/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake pkgconfig makeWrapper ];
> -  buildInputs = [ qtbase libuuid libcap uwsgi grantlee ];
> +  buildInputs = [ qtbase libuuid libcap uwsgi grantlee pcre-cpp ];

... likewise.
