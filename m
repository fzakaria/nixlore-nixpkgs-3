From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix version
Date: Sun, 20 Dec 2026 02:05:02 +0000
Message-ID: <604478.rc4990943946@nixpkgs.nixlore.dev>
In-Reply-To: <604478.patch.d75a484b8b83@nixpkgs.nixlore.dev>
References: <604478@nixpkgs.nixlore.dev> <604478.patch.d75a484b8b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604478#discussion_r4990943946
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220020502.K8fftN9Otg86tZ_27pJ95qrGvuEW3j-3-kYL1nH2Ls4@z>

> diff --git a/pkgs/by-name/op/openbrf/package.nix b/pkgs/by-name/op/openbrf/package.nix
> @@ -13,7 +13,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "openbrf";
> -  version = "unstable-2016-01-09";
> +  version = "0-unstable-2016-01-09";

```suggestion
  version = "0-unstable-2016-11-03";
```
