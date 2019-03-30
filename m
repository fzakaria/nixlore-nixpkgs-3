From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 0.8.0-rc3 -> 2019-03-29
Date: Sat, 30 Mar 2019 01:03:41 +0000
Message-ID: <58553.rc270606938@nixpkgs.nixlore.dev>
In-Reply-To: <58553.rc270604049@nixpkgs.nixlore.dev>
References: <58553@nixpkgs.nixlore.dev> <58553.rc270604049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58553#discussion_r270606938
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -182,16 +182,16 @@ in {
> [...]
> +    rev = "1b939560be5c51deecf875af9dada9d094633bf7";
>  
> -    sha256 = "0wmkis0q2gbj7sgx3ipxngbgzjcf7ay353v3mglf2ay50q4da5i7";
> +    sha256 = "18isg2i8ig6rp1r4ylhz1n5shksrhkzf0mpadhai71v0y21599n0";
>      isUnstable = true;
>  
>      extraPatches = [
> -      # in case this gets out of date, just send Mic92 a pull request!

On a related note, would you be interested in upstreaming this a version of this patch? We have an opportunity to add NixOS to the ZFSoL CI / build farm, and I think not requiring patches would be a step in that direction.
