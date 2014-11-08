From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Sat, 08 Nov 2014 20:57:23 +0000
Message-ID: <1960.c62278533@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-62278533
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to make it super official that I still despise docbook toolchain.
> 
> Following error message is nothing but useless:
> 
> ```
> $ nix-build -A manual pkgs/top-level/release.nix
> these derivations will be built:
>  /nix/store/bl57qvl6xy8qbsaa7nmkwd38h1h42yqy-nixpkgs-manual.drv
> building path(s) ‘/nix/store/sn49zlm4yxc93ly75nsylz8b1hx2sd9v-nixpkgs-manual’
> building /nix/store/sn49zlm4yxc93ly75nsylz8b1hx2sd9v-nixpkgs-manual
> manual.xml:7: element para: Relax-NG validity error : Did not expect element para there
> manual.xml:16: element section: Relax-NG validity error : Did not expect element section there
> manual.xml:16: element section: Relax-NG validity error : Element chapter has extra content: section
> manual.xml:4: element info: Relax-NG validity error : Element book has extra content: info
> manual.xml fails to validate
> ```

At least we know the line number…

What branch is it?
