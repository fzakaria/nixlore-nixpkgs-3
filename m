From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 17 May 2017 15:56:12 +0000
Message-ID: <25610.rc117042267@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115610510@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115610510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117042267
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +      mountPoint = mkOption {
> +        type = types.str;
> +        default = "/keybase";
> +        example = "/home/user/keybase";
> +        description = "Mountpoint for the Keybase filesystem.";
> +      };
> +
> +      createMountPoint = mkOption {

I'm with @Mic92 on this.
