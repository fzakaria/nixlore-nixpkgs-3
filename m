From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Tue, 24 Nov 2026 21:34:34 +0000
Message-ID: <580618.rc4686865251@nixpkgs.nixlore.dev>
In-Reply-To: <580618.patch.d98b9713727b@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev> <580618.patch.d98b9713727b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#discussion_r4686865251
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124213434._nESIYnZjOzqRC3U4U6dDAGgKUt15unREbJae--kjYQ@z>

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -2,41 +2,42 @@
> [...]
>  
> -  version = "2026.5.6";
> -
> -  cargoPackageFlags = [
> -    "--package"
> -    "authentik"
> -  ];
> +  version = "2026.8.5";

```suggestion
  version = "2026.8.6";
```
