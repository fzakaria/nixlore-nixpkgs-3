From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Fri, 12 Jun 2020 22:12:05 +0000
Message-ID: <43089.rc439662303@nixpkgs.nixlore.dev>
In-Reply-To: <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r439662303
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -192,6 +207,20 @@ in {
>          default = true;
>        };
>  
> +      initialConfig = mkOption {

Why is initialConfig needed when extraConfig is also available?
