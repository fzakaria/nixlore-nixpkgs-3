From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: disable parallel building
Date: Sat, 08 Dec 2018 01:01:36 +0000
Message-ID: <51644.rc239985445@nixpkgs.nixlore.dev>
In-Reply-To: <51644.rc239756866@nixpkgs.nixlore.dev>
References: <51644@nixpkgs.nixlore.dev> <51644.rc239756866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51644#discussion_r239985445
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -59,7 +59,7 @@ in stdenv.mkDerivation ({
>  
>    debugInfo = enableDebugInfo;
>  
> -  enableParallelBuilding = true;
> +  enableParallelBuilding = false;

Thanks, added.
