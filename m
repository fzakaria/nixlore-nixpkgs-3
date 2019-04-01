From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2019.0.117 -> 2019.3.199
Date: Mon, 01 Apr 2019 18:58:43 +0000
Message-ID: <58689.rc271006503@nixpkgs.nixlore.dev>
In-Reply-To: <58689.patch.734c6c21cb77@nixpkgs.nixlore.dev>
References: <58689@nixpkgs.nixlore.dev> <58689.patch.734c6c21cb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58689#discussion_r271006503
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -6,19 +6,19 @@
> [...]
>  
>    src = if stdenvNoCC.isDarwin
>      then
>        (fetchurl {
> -        url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13565/m_mkl_${version}.dmg";
> -        sha256 = "1f1jppac7vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";
> +        url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/15235/m_mkl_${version}.dmg";
> +        sha256 = "1f1jppac8vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";

```suggestion
        sha256 = "14b3ciz7995sqcd6jz7hc8g2x4zwvqxmgxgni46vrlb7n523l62f";
```
