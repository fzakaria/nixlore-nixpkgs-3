From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbackup: Fix and refactor the postgres backup module
Date: Wed, 20 Jun 2018 16:23:25 +0000
Message-ID: <42133.rc196848244@nixpkgs.nixlore.dev>
In-Reply-To: <42133.rc196721178@nixpkgs.nixlore.dev>
References: <42133@nixpkgs.nixlore.dev> <42133.rc196721178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42133#discussion_r196848244
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -50,10 +50,10 @@ in {
>          '';
>        };
>  
> -      period = mkOption {
> +      startAt = mkOption {

OK. Do we need to also mention the change in the release notes?
