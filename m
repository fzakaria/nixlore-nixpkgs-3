From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Wed, 25 Dec 2019 22:42:04 +0000
Message-ID: <76480.rc361340642@nixpkgs.nixlore.dev>
In-Reply-To: <76480.rc361332030@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev> <76480.rc361332030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#discussion_r361340642
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -161,11 +161,20 @@ let
>              ["--network=host"]
>            '';
>          };
> +
> +        enableOnBoot = mkOption {

I struggled with finding a good name for it (it's a programmers greatest enemy) and decided to follow https://nixos.org/nixos/options.html#virtualisation.docker.enableonboot in the end.  
Thanks for pointing it out, I forgot to ask about the name in the PR.
