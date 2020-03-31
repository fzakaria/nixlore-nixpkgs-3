From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Tue, 31 Mar 2020 08:07:38 +0000
Message-ID: <83529.rc400719546@nixpkgs.nixlore.dev>
In-Reply-To: <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev> <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#discussion_r400719546
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -197,10 +198,12 @@ in {
>        Deduplicating backups using BorgBackup.
>        Adding a job will cause a borg-job-NAME wrapper to be added
>        to your system path, so that you can perform maintenance easily.
> +      See also the chapter about  See also the chapter about BorgBackup in the NixOS manual.

Typo?
