From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 10 Jan 2018 13:17:10 +0000
Message-ID: <33673.rc160673218@nixpkgs.nixlore.dev>
In-Reply-To: <33673.r87829714@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.r87829714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r160673218
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter.nix b/nixos/modules/services/development/jupyter.nix
> @@ -0,0 +1,236 @@
> [...]
> +        };
> +      };
> +      example = lib.literalExample ''
> +        {
> +          "python3" = {
> +            name = "Python 3 for Machine Learning";
> +            env = (pkgs.python36.withPackages (pythonPackages: with pythonPackages; [
> +              notebook

same here
