From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs 1.2.2
Date: Thu, 28 Jun 2018 21:52:56 +0000
Message-ID: <42662.rc198998209@nixpkgs.nixlore.dev>
In-Reply-To: <42662.rc198958241@nixpkgs.nixlore.dev>
References: <42662@nixpkgs.nixlore.dev> <42662.rc198958241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42662#discussion_r198998209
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

Just tried building it locally with all tests enabled. It works fine with the latest version. I'll try to remember removing it next time I update if no one else wants to. Thanks!
