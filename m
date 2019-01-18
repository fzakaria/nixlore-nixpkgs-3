From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Fri, 18 Jan 2019 11:07:06 +0000
Message-ID: <54258.rc249005453@nixpkgs.nixlore.dev>
In-Reply-To: <54258.rc248973478@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.rc248973478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r249005453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -180,10 +181,10 @@ in {
> [...]
>  
>      # this package should point to a version / git revision compatible with the latest kernel release
> -    version = "0.8.0-rc2";
> +    version = "0.8.0-rc3";
>  
> -    rev = "af2e8411dacbc694b1aaf9074e68a9d12270e74c";
> -    sha256 = "0wm7x9dwrw30jnjlnz6a224h88qd6a5794pzbjsih50lqb10g2gy";
> +    rev = "9b626c126e78cdc36200b66c7cd1dc6a06cf400d";

The cuurent patch URL changes when changing `rev` but one may forget changing the hash (which changes due to the patch name change). There is no disadvantage in using a specific commit as patch as long as it applies cleanly.
