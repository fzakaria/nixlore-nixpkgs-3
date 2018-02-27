From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Tue, 27 Feb 2018 14:11:27 +0000
Message-ID: <35439.rc170933240@nixpkgs.nixlore.dev>
In-Reply-To: <35439.rc170448099@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev> <35439.rc170448099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#discussion_r170933240
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
> @@ -369,95 +371,98 @@ rec {
> [...]
>      propagatedBuildInputs = [ core_extended async ];
>      meta = {
>        description = "Shell helpers for Async";
>      };
>    };
>  
> +  # Broken due to ctypes build failure (upgrading ctypes may possibly work, but
> +  # opens a world of pain)

I'll fix this when the PR (https://github.com/NixOS/nixpkgs/pull/35418) gets merged.
