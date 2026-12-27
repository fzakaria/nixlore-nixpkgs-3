From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flood-for-transmission: 1.0.1 -> 2.1.0
Date: Sun, 27 Dec 2026 22:23:44 +0000
Message-ID: <607556.rc5068786964@nixpkgs.nixlore.dev>
In-Reply-To: <607556.patch.e26126640e25@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev> <607556.patch.e26126640e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556#discussion_r5068786964
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227222344.2jviglzQWQz1Btvu9GiMRkSIyV4ggMCBuIcPblaCmp0@z>

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -8,23 +8,25 @@
> [...]
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "johman10";
>      repo = "flood-for-transmission";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-c1K7ldraw9lzVtABz39B9569jHEuo6N3Iy8aCCfBOXE=";
> +    hash = "sha256-DnbGOyrNCQsXa2sFic6wU9E+acWOa+rJWO5dTPemp+E=";

```suggestion
    hash = "sha256-wUYtJGLGmy1ZA2+f6V7dMJc95pp8DIo7NfuTW1+9s7Y=";
```
