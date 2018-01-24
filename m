From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aview: init at 1.3.0rc1
Date: Wed, 24 Jan 2018 00:36:26 +0000
Message-ID: <34168.rc163424477@nixpkgs.nixlore.dev>
In-Reply-To: <34168.patch.c4fee316c04d@nixpkgs.nixlore.dev>
References: <34168@nixpkgs.nixlore.dev> <34168.patch.c4fee316c04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34168#discussion_r163424477
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aalib/default.nix b/pkgs/development/libraries/aalib/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation {
>      )
>    '';
>  
> -  buildInputs = [ ncurses ];
> +  propagatedBuildInputs = [ ncurses ];

What for?
