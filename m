From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.13 -> 1.14.1
Date: Sun, 15 Jan 2017 16:52:25 +0000
Message-ID: <21855.rc96141954@nixpkgs.nixlore.dev>
In-Reply-To: <21855.rc96126094@nixpkgs.nixlore.dev>
References: <21855@nixpkgs.nixlore.dev> <21855.rc96126094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21855#discussion_r96141954
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
> @@ -1,21 +1,17 @@
> [...]
> -    urls = let file_md5 = "fb8ffc8d8072e13dd5799131e889bfa5"; # for fedora mirror
> -      in [
> -        ("http://pkgs.fedoraproject.org/repo/extras/ed"
> -          + "/${name}.tar.bz2/${file_md5}/${name}.tar.bz2")
> -        "http://fossies.org/linux/privat/${name}.tar.bz2"
> -      ];
> -    sha256 = "1iym2fsamxr886l3sz8lqzgf00bip5cr0aly8jp04f89kf5mvl0j";
> +    url = "http://fossies.org/linux/privat/${name}.tar.gz";

Great. I checked with the md5 hash and had a 404 reply, but since the sha256 version is there, I’ll use it.
