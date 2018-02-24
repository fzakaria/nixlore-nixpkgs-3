From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix2 on 17.09
Date: Sat, 24 Feb 2018 15:59:15 +0000
Message-ID: <35468.rc170424797@nixpkgs.nixlore.dev>
In-Reply-To: <35468.patch.0b2a32e9c194@nixpkgs.nixlore.dev>
References: <35468@nixpkgs.nixlore.dev> <35468.patch.0b2a32e9c194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35468#discussion_r170424797
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -39,23 +39,23 @@ let
>      inherit name src;
>      version = lib.getVersion name;
>  
> -    is112 = lib.versionAtLeast version "1.12pre";
> +    is20 = lib.versionAtLeast version "2.0pre";

I'm not sure if this needs to be changed. 2.0 is bigger than 1.12 right?
