From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.purescript-psa: init at 0.7.3
Date: Tue, 03 Dec 2019 00:11:03 +0000
Message-ID: <74727.rc352926515@nixpkgs.nixlore.dev>
In-Reply-To: <74727.rc352361109@nixpkgs.nixlore.dev>
References: <74727@nixpkgs.nixlore.dev> <74727.rc352361109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727#discussion_r352926515
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -363,7 +363,7 @@ let
>  
>          npm ${forceOfflineFlag} --nodedir=${nodeSources} ${npmFlags} ${stdenv.lib.optionalString production "--production"} rebuild
>  
> -        if [ "''${dontNpmInstall-}" != "1" ]

This has been reported upstream in https://github.com/svanderburg/node2nix/issues/162.
