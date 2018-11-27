From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:35:21 +0000
Message-ID: <51137.rc236815347@nixpkgs.nixlore.dev>
In-Reply-To: <51137.rc236814467@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev> <51137.rc236814467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#discussion_r236815347
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -15,7 +16,7 @@ let
>      setOutputFlags = false; # $out retains configureFlags :-/
>  
>      buildInputs =
> -      [ zlib readline openssl libxml2 makeWrapper ]
> +      [ zlib readline openssl libxml2 makeWrapper systemd ]

You're right, will fix.
