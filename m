From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bravia_tv: init at 1.0.1
Date: Sat, 28 Mar 2020 08:09:03 +0000
Message-ID: <78014.rc399634855@nixpkgs.nixlore.dev>
In-Reply-To: <78014.rc399634593@nixpkgs.nixlore.dev>
References: <78014@nixpkgs.nixlore.dev> <78014.rc399634593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78014#discussion_r399634855
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -505,6 +505,8 @@ in {
>  
>    boltons = callPackage ../development/python-modules/boltons { };
>  
> +  bravia_tv = callPackage ../development/python-modules/bravia_tv { };

attribute name, directory, pname fixed.
