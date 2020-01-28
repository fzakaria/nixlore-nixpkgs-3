From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Tue, 28 Jan 2020 08:03:30 +0000
Message-ID: <78366.rc371652694@nixpkgs.nixlore.dev>
In-Reply-To: <78366.rc371130708@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.rc371130708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371652694
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -153,6 +163,24 @@ let
>            example = "/var/lib/hello_world";
>          };
>  
> +        containerDependencies = mkOption {

So, ok. Let's do it.
One last thing here: what about naming this option `dependsOn` since this is the nomenclature used in docker-compose file?
