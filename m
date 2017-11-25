From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Sat, 25 Nov 2017 14:49:04 +0000
Message-ID: <30975.rc153047404@nixpkgs.nixlore.dev>
In-Reply-To: <30975.rc149705760@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev> <30975.rc149705760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r153047404
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -301,6 +301,8 @@ with pkgs;
>        inherit kernel rootModules allowMissing;
>      };
>  
> +  mkShell = callPackage ../build-supports/shell-builder.nix { };

fixed
