From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS snapper integration
Date: Fri, 07 Jul 2017 07:51:50 +0000
Message-ID: <27154.rc126088156@nixpkgs.nixlore.dev>
In-Reply-To: <27154.patch.2648be7f5941@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev> <27154.patch.2648be7f5941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154#discussion_r126088156
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +      type = types.attrsOf (types.submodule {
> +        options = {
> +          subvolume = mkOption {
> +            type = types.path;
> +            description = ''
> +              Path of the subvolume or mount point.
> +              This path is a subvolume and has to contain a subvolumed named

subvolumed -> subvolume?
