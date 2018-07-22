From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs 1.2.2
Date: Sun, 22 Jul 2018 19:55:53 +0000
Message-ID: <42662.rc204252612@nixpkgs.nixlore.dev>
In-Reply-To: <42662.rc198958241@nixpkgs.nixlore.dev>
References: <42662@nixpkgs.nixlore.dev> <42662.rc198958241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42662#discussion_r204252612
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bfs/default.nix b/pkgs/tools/system/bfs/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      repo = "bfs";
>      owner = "tavianator";
>      rev = version;
> -    sha256 = "1dgc31l5d20i0v78c51xga4lr78b5x8dz6yzsvbhlgs0abi0nynx";
> +    sha256 = "0a7zsipvndvg1kp2i35jrg9y9kncj7i6mp36dhpj8zjmkm5d5b8g";
>    };
>  
>    # Disable fstype test, tries to read /etc/mtab

The next version was merged and there is now an open PR here https://github.com/NixOS/nixpkgs/pull/43810.
