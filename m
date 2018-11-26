From: "dawehner" <dawehner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 13:27:25 +0000
Message-ID: <51047.rc236252652@nixpkgs.nixlore.dev>
In-Reply-To: <51047.rc236200904@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev> <51047.rc236200904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#discussion_r236252652
X-GitHub-Login: dawehner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -132,6 +132,8 @@ with pkgs;
>  
>    deadcode = callPackage ../development/tools/deadcode { };
>  
> +  tychus = callPackage ../development/tools/tychus { };

Thank  you!
