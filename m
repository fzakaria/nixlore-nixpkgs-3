From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocproxy: 1.50 -> 1.60
Date: Mon, 06 Mar 2017 12:51:37 +0000
Message-ID: <23368.rc104406085@nixpkgs.nixlore.dev>
In-Reply-To: <23368.patch.053533376621@nixpkgs.nixlore.dev>
References: <23368@nixpkgs.nixlore.dev> <23368.patch.053533376621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23368#discussion_r104406085
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ocproxy/default.nix b/pkgs/tools/networking/ocproxy/default.nix
> @@ -1,17 +1,18 @@
> [...]
>      repo = "ocproxy";
>      rev = "v${version}";
> -    sha256 = "136vlk2svgls5paf17xi1zahcahgcnmi2p55khh7zpqaar4lzw6s";
> +    sha256 = "03323nnhb4y9nzwva04mq7xg03dvdrgp689g89f69jqc261skcqx";
>    };
> -
> -  buildInputs = [ autoconf automake libevent ];
> +

Just a heads up, there is some whitespace on the end of this line that doesn't need to be there. I fixed it for you :) Depending on your editor, it may have a plugin called "EditorConfig" which will do this automatically.
