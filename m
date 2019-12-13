From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: enable vsock connections
Date: Fri, 13 Dec 2019 04:51:26 +0000
Message-ID: <75581.rc357484655@nixpkgs.nixlore.dev>
In-Reply-To: <75581.rc357484357@nixpkgs.nixlore.dev>
References: <75581@nixpkgs.nixlore.dev> <75581.rc357484357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75581#discussion_r357484655
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -4,7 +4,7 @@ with lib;
>  
>  let
>    cfg = config.services.xrdp;
> -  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } ''
> +  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } (''

nevermind they are, I'm tired... no more reviews for me xD
