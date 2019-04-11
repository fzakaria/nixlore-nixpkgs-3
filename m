From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alsa-{oss,tools}: 1.1.6 -> 1.1.8
Date: Thu, 11 Apr 2019 20:33:25 +0000
Message-ID: <57918.rc274637827@nixpkgs.nixlore.dev>
In-Reply-To: <57918.patch.8f6aa781e8b4@nixpkgs.nixlore.dev>
References: <57918@nixpkgs.nixlore.dev> <57918.patch.8f6aa781e8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57918#discussion_r274637827
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-oss/default.nix b/pkgs/os-specific/linux/alsa-oss/default.nix
> @@ -1,7 +1,8 @@
>  {stdenv, fetchurl, alsaLib, gettext, ncurses, libsamplerate}:
>  
>  stdenv.mkDerivation rec {
> -  name = "alsa-oss-1.1.8";
> +  name = "alsa-oss-${version}";

```suggestion
  pname = "alsa-oss";
```
