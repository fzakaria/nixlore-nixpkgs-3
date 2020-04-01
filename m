From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool: 1.3 -> unstable-2019-07-01
Date: Wed, 01 Apr 2020 21:22:46 +0000
Message-ID: <84034.rc401917606@nixpkgs.nixlore.dev>
In-Reply-To: <84034.patch.9531fbaf0959@nixpkgs.nixlore.dev>
References: <84034@nixpkgs.nixlore.dev> <84034.patch.9531fbaf0959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84034#discussion_r401917606
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool/default.nix b/pkgs/misc/rkdeveloptool/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "rkdeveloptool";
> -  version = "1.3";
> +  version = "1.3-62";

```suggestion
  version = "unstable-2019-06-30";
```
This should follow the naming convention for packages that don't use a stable release, see: https://nixos.org/nixpkgs/manual/#sec-package-naming
