From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 09:48:39 +0000
Message-ID: <608362.rc5072499521@nixpkgs.nixlore.dev>
In-Reply-To: <608362.rc5072019604@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev> <608362.rc5072019604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362#discussion_r5072499521
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix
> @@ -4,10 +4,11 @@
>  }:
>  
>  buildPythonPackage {
> +  pname = "pyremctl";
>    format = "setuptools";
> +
>    inherit (remctl-c)
>      meta

Good point. I changed `description` and `homepage` to be more suitable also.
