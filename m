From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.18 -> 4.20
Date: Wed, 27 Sep 2017 03:32:41 +0000
Message-ID: <29781.rc141237486@nixpkgs.nixlore.dev>
In-Reply-To: <29781.rc141050715@nixpkgs.nixlore.dev>
References: <29781@nixpkgs.nixlore.dev> <29781.rc141050715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29781#discussion_r141237486
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11638,7 +11638,8 @@ with pkgs;
>    oracleXE = callPackage ../servers/sql/oracle-xe { };
>  
>    softether_4_18 = callPackage ../servers/softether/4.18.nix { };

I add `services.softether.package` option for this, we could use this version when we got something wrong in new version.
