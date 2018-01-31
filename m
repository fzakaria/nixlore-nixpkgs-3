From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 31 Jan 2018 20:52:46 +0000
Message-ID: <33673.rc165183027@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r165183027
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
> @@ -0,0 +1,16 @@
> +{ python3
> +, jupyterKernels
> +, kernelDefinitions ? jupyterKernels.defaultKernelDefinition

This is neat.
