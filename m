From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Tue, 12 Feb 2019 18:46:24 +0000
Message-ID: <55658.rc256094224@nixpkgs.nixlore.dev>
In-Reply-To: <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256094224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -168,6 +168,10 @@ in {
>  
>    aioimaplib = callPackage ../development/python-modules/aioimaplib { };
>  
> +  aiolifx = callPackage ../development/python-modules/aiolifx { };
> +
> +  aiolifx_effects = callPackage ../development/python-modules/aiolifx_effects { };

```suggestion
  aiolifx-effects = callPackage ../development/python-modules/aiolifx-effects { };
```
See https://nixos.org/nixpkgs/manual/#contributing.
