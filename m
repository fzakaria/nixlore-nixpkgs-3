From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photon: 1.0.7 -> 1.3.0
Date: Wed, 01 May 2019 21:04:06 +0000
Message-ID: <60640.rc280215824@nixpkgs.nixlore.dev>
In-Reply-To: <60640.patch.3a1792e7a14a@nixpkgs.nixlore.dev>
References: <60640@nixpkgs.nixlore.dev> <60640.patch.3a1792e7a14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60640#discussion_r280215824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/photon/default.nix b/pkgs/tools/networking/photon/default.nix
> @@ -1,32 +1,27 @@
> [...]
> +python3Packages.buildPythonPackage rec {
>  
> -  src = fetchurl {
> -    url = "https://github.com/s0md3v/Photon/archive/v${version}.tar.gz";
> -    sha256 = "0c5l1sbkkagfxmh8v7yvi6z58mhqbwjyr7fczb5qwxm7la42ah9y";
> -  };
> +  version = "1.3.0";
> +  name = "photon-${version}";

```suggestion
  pname = "photon";
```
