From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Tue, 28 Jan 2020 18:35:09 +0000
Message-ID: <78366.rc371982711@nixpkgs.nixlore.dev>
In-Reply-To: <78366.rc371866719@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.rc371866719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371982711
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
> @@ -1,20 +1,21 @@
> [...]
>        {
>          virtualisation.docker.enable = true;
>  
> -        virtualisation.dockerPreloader.images = [ pkgs.dockerTools.examples.nginx ];
> -
>          docker-containers.nginx = {
>            image = "nginx-container";
> +          imageFile = pkgs.dockerTools.examples.nginx

> There is a syntax error.

Fixed, my bad.

> Please at least run the test first.

Please at least stop being condescending to people who actually contribute, lest they stop contributing.
