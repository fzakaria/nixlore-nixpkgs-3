From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 20:58:00 +0000
Message-ID: <600199.rc4879118897@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879118897
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210205800.F1a3rqvpuUYV_fjwTxwfC-PH4KXSnAA86bAoQZK9WCU@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    numexpr
> +    numpy
> +    scipy
> +    xarray
> +  ];
> +
> +  doCheck = true;
> +  pythonRemoveDeps = [

```suggestion
  doCheck = true;
  
  pythonRemoveDeps = [
```
Are you trying to troll me? Blank lines make code easier to read. I don’t see why this is even up for debate.
