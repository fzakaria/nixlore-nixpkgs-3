From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Fri, 18 Jan 2019 10:58:37 +0000
Message-ID: <54258.rc249003144@nixpkgs.nixlore.dev>
In-Reply-To: <54258.rc248973478@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.rc248973478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r249003144
X-GitHub-Login: Mic92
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

What is the problem with the current patch url?
In any case we should use the right git tag instead of a git revision. I created a new branch that is rebased onto `0.8.0-rc3` -> [nixos-zfs-2019-01-18](https://github.com/Mic92/zfs/tree/nixos-zfs-2019-01-18) just in case.
