From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Mon, 24 Feb 2020 18:22:39 +0000
Message-ID: <72506.rc383433546@nixpkgs.nixlore.dev>
In-Reply-To: <72506.rc348699057@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev> <72506.rc348699057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#discussion_r383433546
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -16,6 +16,7 @@
>  , "browserify"
>  , "castnow"
>  , "clean-css"
> +, "coc-prettier"

Just as a reminder from November, I agree that this is weird, but apparently regenerating the entire node-packages-v10.nix and updating a ton of NPM packages in the process is the blessed path. I'm basing this off of 1) a conversation I had in the #nixos IRC channel and 2) the documentation.
