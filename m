From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.13 -> 1.14.1
Date: Sat, 14 Jan 2017 22:42:40 +0000
Message-ID: <21855.rc96126094@nixpkgs.nixlore.dev>
In-Reply-To: <21855.patch.7a4b15020a1c@nixpkgs.nixlore.dev>
References: <21855@nixpkgs.nixlore.dev> <21855.patch.7a4b15020a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21855#discussion_r96126094
X-GitHub-Login: Mic92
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

why is the mirror removed again? https://github.com/NixOS/nixpkgs/pull/21757
