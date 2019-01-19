From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Sat, 19 Jan 2019 12:24:39 +0000
Message-ID: <54258.rc249243655@nixpkgs.nixlore.dev>
In-Reply-To: <54258.rc248973478@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.rc248973478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r249243655
X-GitHub-Login: aij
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

Like that? The content hash doesn't change, even though the patch is re-fetched due to the name change.
