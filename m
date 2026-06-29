From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyoxigraph: merge definitions with oxigraph package
Date: Mon, 29 Jun 2026 22:35:40 +0000
Message-ID: <529198.rc3495082245@nixpkgs.nixlore.dev>
In-Reply-To: <529198.patch.d30aa5b0c80e@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev> <529198.patch.d30aa5b0c80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#discussion_r3495082245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629223540._arS34b0J0vL0avJ_LMoIfqK6vryd_pzp2DrMf-gAIM@z>

> diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
> @@ -1,18 +1,27 @@
>  {
>    lib,
> -  rustPlatform,
> +  apple-sdk_15,
> +  buildPythonPackage ? null,

```suggestion
```
