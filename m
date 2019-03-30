From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 0.8.0-rc3 -> 2019-03-29
Date: Sat, 30 Mar 2019 05:25:04 +0000
Message-ID: <58553.rc270613905@nixpkgs.nixlore.dev>
In-Reply-To: <58553.rc270604049@nixpkgs.nixlore.dev>
References: <58553@nixpkgs.nixlore.dev> <58553.rc270604049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58553#discussion_r270613905
X-GitHub-Login: sjau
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

> Please do that instead of deleting the comment.

This just got deleted by accident.
