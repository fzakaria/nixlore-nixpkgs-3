From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Sun, 06 Jun 2021 02:23:53 +0000
Message-ID: <81061.rc646061675@nixpkgs.nixlore.dev>
In-Reply-To: <81061.patch.cf88d436dc2a@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.patch.cf88d436dc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r646061675
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -88,6 +90,10 @@
>      };
>    };
>  
> +  git-undo = callPackage ./git-undo { };

Put these in alphabetical ordering.
