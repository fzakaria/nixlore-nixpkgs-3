From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmc-utils: 2015-11-18 -> 2018-03-27
Date: Mon, 20 Aug 2018 12:48:56 +0000
Message-ID: <45378.rc211248644@nixpkgs.nixlore.dev>
In-Reply-To: <45378.patch.2ec116130e5d@nixpkgs.nixlore.dev>
References: <45378@nixpkgs.nixlore.dev> <45378.patch.2ec116130e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45378#discussion_r211248644
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
> @@ -2,12 +2,12 @@
> [...]
>      url = "git://git.kernel.org/pub/scm/linux/kernel/git/cjb/mmc-utils.git";
> -    rev = "44f94b925894577f9ffcf2c418dd013a5e582648";
> -    sha256 = "0hkdzc71pdnscbpdpgwljcchiyancarldjyd0w609sy18bky833x";
> +    rev = "b4fe0c8c0e57a74c01755fa9362703b60d7ee49d";
> +    sha256 = "01llwan5j40mv5p867f31lm87qh0hcyhy892say60y5pxc0mzpyn";
>    };
>  
>    makeFlags = "CC=${stdenv.cc.targetPrefix}cc";

it is a bit weird though, that it does not use `makeFlags = "CC=cc";` instead.
