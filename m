From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sun, 04 Feb 2018 07:02:33 +0000
Message-ID: <34559.rc165835403@nixpkgs.nixlore.dev>
In-Reply-To: <34559.rc165828101@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.rc165828101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165835403
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -75,6 +79,23 @@ in
>            '';
>        };
>  
> +      enableCryptoStability = mkOption {
> +        type = types.bool;
> +        default = false;

I did make those changes now. I also altered description for the config options accordingly.
