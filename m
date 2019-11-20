From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Wed, 20 Nov 2019 19:21:57 +0000
Message-ID: <72506.rc348699057@nixpkgs.nixlore.dev>
In-Reply-To: <72506.patch.47069c019fde@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev> <72506.patch.47069c019fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#discussion_r348699057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -16,6 +16,7 @@
>  , "browserify"
>  , "castnow"
>  , "clean-css"
> +, "coc-prettier"

shouldn't that cause a change in pkgs/development/node-packages/node-packages-v10.nix, instead it generates a new file, which seems weird to me.
