From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Wed, 20 Nov 2019 19:20:04 +0000
Message-ID: <72506.rc348698088@nixpkgs.nixlore.dev>
In-Reply-To: <72506.patch.79ca23ba68c2@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev> <72506.patch.79ca23ba68c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#discussion_r348698088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
> @@ -2047,13 +2047,13 @@ let
>          sha512 = "w2VwSrBoHa5BsSyH+KxEqeQBAllHhccyMFVHtGtdMpF4W7IRWfZjFiQceJPChOeTsSDVUpER2T8FA93pr0L+QA==";
>        };
>      };
> -    "temp-0.9.0" = {
> +    "temp-0.9.1" = {

I think this change is unrelated, you added a package to the v10 list, but an entry was updated in the v12 list
