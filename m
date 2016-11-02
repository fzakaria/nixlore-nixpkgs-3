From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services: Add Interplanetary File System service - rebased
Date: Wed, 02 Nov 2016 18:43:01 +0000
Message-ID: <20087.rc86214674@nixpkgs.nixlore.dev>
In-Reply-To: <20087.patch.00b9a5441041@nixpkgs.nixlore.dev>
References: <20087@nixpkgs.nixlore.dev> <20087.patch.00b9a5441041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20087#discussion_r86214674
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,114 @@
> [...]
> +          Whether IPFS should try to migrate the file system automatically.
> +        '';
> +      };
> +
> +      enableGC = mkOption {
> +        default = false;
> +        description = ''
> +          Whether to enable automatic garbadge collection.

s/garbadge/garbage/
