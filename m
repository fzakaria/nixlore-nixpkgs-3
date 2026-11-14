From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rayforge: 1.11.2 -> 1.14.0
Date: Sat, 14 Nov 2026 02:55:08 +0000
Message-ID: <587263.rc4571079556@nixpkgs.nixlore.dev>
In-Reply-To: <587263.patch.e3db651e9c6e@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev> <587263.patch.e3db651e9c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263#discussion_r4571079556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114025508.9YA7sHR2XxyusCpnScmsVqN9RuINduz3XZdZv_sxarw@z>

> diff --git a/pkgs/development/python-modules/raydriver/default.nix b/pkgs/development/python-modules/raydriver/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-W5Oj+tpr2fSUtb1vGPl/ZMvSJENG21NEtCCRdr2I+vE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    cargo
> +    rustc

```suggestion
```
