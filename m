From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.superbuffer: fix build
Date: Sun, 24 Mar 2019 10:04:03 +0000
Message-ID: <58199.rc268426446@nixpkgs.nixlore.dev>
In-Reply-To: <58199.patch.32ec718b57ac@nixpkgs.nixlore.dev>
References: <58199@nixpkgs.nixlore.dev> <58199.patch.32ec718b57ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58199#discussion_r268426446
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1217,6 +1217,13 @@ self: super: {
>      })];
>    });
>  
> +  # Remove unecessary constraint

Please report this issue upstream and attach the URL of the ticket/GH issue here in a comment.
