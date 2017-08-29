From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add behave
Date: Tue, 29 Aug 2017 07:15:25 +0000
Message-ID: <28628.rc135710249@nixpkgs.nixlore.dev>
In-Reply-To: <28628.patch.a11c72c574a7@nixpkgs.nixlore.dev>
References: <28628@nixpkgs.nixlore.dev> <28628.patch.a11c72c574a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28628#discussion_r135710249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -28756,7 +28756,17 @@ EOF
> [...]
> +
> +  pyhamcrest = callPackage ../development/python-modules/pyhamcrest { };
> + 
> +  parse = callPackage ../development/python-modules/parse { };
> +  
> +  parse-type = callPackage ../development/python-modules/parse-type { };
> +
> +  pytest-runner = callPackage ../development/python-modules/pytest-runner { };

You forget to remove this line.
