From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gitlab: 12.7.6 -> 12.8.1
Date: Tue, 03 Mar 2020 18:09:43 +0000
Message-ID: <81556.rc387200515@nixpkgs.nixlore.dev>
In-Reply-To: <81556.patch.ea2218e33c72@nixpkgs.nixlore.dev>
References: <81556@nixpkgs.nixlore.dev> <81556.patch.ea2218e33c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81556#discussion_r387200515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -16,15 +17,24 @@ let
>          };
>        };
>    };
> +  libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {

Can you add a note about this fix in the commit description?
