From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Tue, 03 Dec 2019 22:46:32 +0000
Message-ID: <74321.rc353463783@nixpkgs.nixlore.dev>
In-Reply-To: <74321.patch.9f1b240f9d6d@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev> <74321.patch.9f1b240f9d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#discussion_r353463783
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman-notify/default.nix b/pkgs/tools/networking/connman/connman-notify/default.nix
> @@ -1,38 +1,28 @@
> [...]
>      repo = "connman-notify";
> -    rev = "0ed9b5e4a0e1f03c83c4589cabf410cac66cd11d";
> -    sha256 = "0lhk417fdg3qxs1marpqp277bdxhwnbyrld9xj224bfk5v7xi4bg";
> +    rev = "24b10a51721b54d932f4cd61ef2756423768c015";
> +    sha256 = "1k5b5y6114yna2cm0cq82xilicran63hrhlklgv7k3p89057xh8j";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];

please add `gobject-introspection` and `wrapGAppsHook`.
