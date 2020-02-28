From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: move from python-module to application
Date: Fri, 28 Feb 2020 17:57:28 +0000
Message-ID: <81192.rc385838799@nixpkgs.nixlore.dev>
In-Reply-To: <81192.rc385574822@nixpkgs.nixlore.dev>
References: <81192@nixpkgs.nixlore.dev> <81192.rc385574822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81192#discussion_r385838799
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3706,8 +3706,6 @@ in {
>  
>    git-sweep = callPackage ../development/python-modules/git-sweep { };
>  
> -  glances = callPackage ../development/python-modules/glances { };

agreed
