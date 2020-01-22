From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.30.1 -> 3.31.0 (security)
Date: Wed, 22 Jan 2020 22:16:19 +0000
Message-ID: <78320.rc369834657@nixpkgs.nixlore.dev>
In-Reply-To: <78320.patch.6dfe2162783d@nixpkgs.nixlore.dev>
References: <78320@nixpkgs.nixlore.dev> <78320.patch.6dfe2162783d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78320#discussion_r369834657
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -10,12 +10,12 @@ in
> [...]
> -  version = "3.30.1";
> +  version = "3.31.0";
>  
>    # NB! Make sure to update analyzer.nix src (in the same directory).
>    src = fetchurl {
> -    url = "https://sqlite.org/2019/sqlite-autoconf-${archiveVersion version}.tar.gz";
> -    sha256 = "0q4f57a5995wz9c7dfiqy9zwl0kn0b900nxwinqa3llv13dm0nlc";
> +    url = "https://sqlite.org/2030/sqlite-autoconf-${archiveVersion version}.tar.gz";

That doesn't seem right.
