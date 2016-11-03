From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services: Add Interplanetary File System service - rebased
Date: Thu, 03 Nov 2016 11:00:24 +0000
Message-ID: <20087.rc86320303@nixpkgs.nixlore.dev>
In-Reply-To: <20087.rc86215097@nixpkgs.nixlore.dev>
References: <20087@nixpkgs.nixlore.dev> <20087.rc86215097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20087#discussion_r86320303
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  ###### interface
> +
> +  options = {
> +
> +    services.ipfs = {
> +
> +      enable = mkOption {

done
