From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: Add --debug flag to update.py.
Date: Fri, 27 Mar 2020 11:55:43 +0000
Message-ID: <83008.rc399212644@nixpkgs.nixlore.dev>
In-Reply-To: <83008.rc399209175@nixpkgs.nixlore.dev>
References: <83008@nixpkgs.nixlore.dev> <83008.rc399209175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83008#discussion_r399212644
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -407,6 +407,12 @@ def parse_args():
>          default=DEFAULT_OUT,
>          help="Filename to save generated nix code",
>      )
> +    parser.add_argument(
> +        "--debug",

You can mention in the help test that this is useful for debugging.
