From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c14: c14-cli-2016-09-09 -> c14-cli-2017-20-05
Date: Sun, 21 May 2017 07:42:27 +0000
Message-ID: <25948.rc117625556@nixpkgs.nixlore.dev>
In-Reply-To: <25948.patch.52b41c5a30cb@nixpkgs.nixlore.dev>
References: <25948@nixpkgs.nixlore.dev> <25948.patch.52b41c5a30cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25948#discussion_r117625556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
> @@ -1,15 +1,15 @@
> [...]
>      repo = "c14-cli";
> -    rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
> -    sha256 = "1k53lii2c04j8cy1bnyfvckl9fglprxp75cmbg15lrp9iic2w22a";
> +    rev = "97f437ef5133f73edd551c883db3076c76cb1f6b";
> +    sha256 = "1b44bh0zhh6rhw4d3nprnnxhjgaskl9kzp2cvwwyli5svhjxrfdj";
>    };
>  
>    goDeps = ./deps.nix;

Did no dependency change since then? Did you use `glide` as described in repository and use `go2nix` to update `deps.nix`?
