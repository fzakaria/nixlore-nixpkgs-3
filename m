From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicityBackup module: init at v1.3.0
Date: Fri, 01 Sep 2017 18:15:33 +0000
Message-ID: <28850.rc136635912@nixpkgs.nixlore.dev>
In-Reply-To: <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev> <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850#discussion_r136635912
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity-backup.nix b/nixos/modules/services/backup/duplicity-backup.nix
> @@ -0,0 +1,174 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable Duplicity.
> +        '';
> +      };
> +
> +      onCalendar = mkOption {

A potential improvement for the future is to support multiple backup jobs.
