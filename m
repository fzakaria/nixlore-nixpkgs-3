From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:38:13 +0000
Message-ID: <83788.rc400445860@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400445860
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -450,6 +453,13 @@ def parse_args():
> [...]
>          )
>      )
> +    parser.add_argument(
> +        "--add",
> +        "-a",
> +        dest="add_plugins",
> +        action="append",
> +        help="Plugin to add to vimPlugins in the form owner/repo",

It would be nice to mention that this has to be hosted on github.
