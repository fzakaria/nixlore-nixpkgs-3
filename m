From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Wed, 10 Apr 2019 18:45:58 +0000
Message-ID: <58795.rc274104926@nixpkgs.nixlore.dev>
In-Reply-To: <58795.patch.b93df0306b50@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev> <58795.patch.b93df0306b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#discussion_r274104926
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -182,17 +182,14 @@ in {
> [...]
> +    version = "unstable-2019-04-01";
>  
> -    sha256 = "0wmkis0q2gbj7sgx3ipxngbgzjcf7ay353v3mglf2ay50q4da5i7";
> +    sha256 = "198ihsm890cng5sfbrbvf01cmxvawi06pnhcn0b9ycpskf595i3b";
>      isUnstable = true;
>  
>      extraPatches = [
> -      # in case this gets out of date, just send Mic92 a pull request!

cc @Mic92
