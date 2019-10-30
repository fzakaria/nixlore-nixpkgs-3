From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cherrypy: 18.1.2 -> 18.3.0 and fix tests
Date: Wed, 30 Oct 2019 00:50:36 +0000
Message-ID: <72276.rc340390418@nixpkgs.nixlore.dev>
In-Reply-To: <72276.patch.4e559ec82b64@nixpkgs.nixlore.dev>
References: <72276@nixpkgs.nixlore.dev> <72276.patch.4e559ec82b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72276#discussion_r340390418
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -7,29 +7,24 @@
> [...]
>      pname = "CherryPy";
>      inherit version;
> -    sha256 = "1w3hpsg7q8shdmscmbqk00w90lcw3brary7wl1a56k5h7nx33pj8";
> +    sha256 = "0q6cs4vrv0rwim4byxfizrlp4h6hmwg3n4baz0ga66vvgiz6hgk8";
>    };
>  
> -  # Remove patches once 96b34df and 14c12d2
> +  # Remove patches once 88d2163 and 713f672

I only see 1 patch
```suggestion
  # Remove patches once 88d2163
```
