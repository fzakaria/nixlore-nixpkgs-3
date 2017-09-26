From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.18 -> 4.20
Date: Tue, 26 Sep 2017 13:12:06 +0000
Message-ID: <29781.rc141050715@nixpkgs.nixlore.dev>
In-Reply-To: <29781.patch.7e4e2667ae95@nixpkgs.nixlore.dev>
References: <29781@nixpkgs.nixlore.dev> <29781.patch.7e4e2667ae95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29781#discussion_r141050715
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11638,7 +11638,8 @@ with pkgs;
>    oracleXE = callPackage ../servers/sql/oracle-xe { };
>  
>    softether_4_18 = callPackage ../servers/softether/4.18.nix { };

Do we need to keep 4.18 around?
