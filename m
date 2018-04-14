From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 14 Apr 2018 20:52:00 +0000
Message-ID: <38948.rc181563412@nixpkgs.nixlore.dev>
In-Reply-To: <38948.rc181563404@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.rc181563404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r181563412
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          '';
> +          example = [
> +            "sftp.command='ssh backup@192.168.1.100 -i /home/user/.ssh/id_rsa -s sftp"
> +          ];
> +        };
> +        initialize = mkOption {
> +          type = types.bool;
> +          default = false;

yes
