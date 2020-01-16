From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 23:34:58 +0000
Message-ID: <77787.rc367703949@nixpkgs.nixlore.dev>
In-Reply-To: <77787.rc367699688@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.rc367699688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367703949
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +    azure-keyvault-keys
> +    azure-keyvault-secrets
> +    azure-mgmt-compute
> +    azure-mgmt-keyvault
> +    azure-mgmt-network
> +    azure-mgmt-storage
> +    azure-mgmt-web
> +    azure-storage-file

pkg route means that you have adapt to major bumps to azure* packages, but it's do-able.
