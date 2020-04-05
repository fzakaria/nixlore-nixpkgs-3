From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-postgresql: don't check
Date: Sun, 05 Apr 2020 09:33:19 +0000
Message-ID: <84272.rc403675102@nixpkgs.nixlore.dev>
In-Reply-To: <84272.patch.69996c857038@nixpkgs.nixlore.dev>
References: <84272@nixpkgs.nixlore.dev> <84272.patch.69996c857038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84272#discussion_r403675102
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1474,7 +1474,9 @@ self: super: {
>      vty = self.vty_5_28_2;
>    });
>  
> +  # Test suite requires database

thanks for adding this comment as well
