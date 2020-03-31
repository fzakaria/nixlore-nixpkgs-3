From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Tue, 31 Mar 2020 08:18:15 +0000
Message-ID: <83529.rc400725815@nixpkgs.nixlore.dev>
In-Reply-To: <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev> <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#discussion_r400725815
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -0,0 +1,180 @@
> [...]
> +  <filename>modules/services/backup/rsnapshot.nix</filename>
> + </para>
> + <para>
> +  <emphasis>Upstream documentation:</emphasis>
> +  <link xlink:href="https://borgbackup.readthedocs.io/"/>
> + </para>
> + <para>
> +  <link xlink:href="https://www.borgbackup.org/">BorgBackup</link> (short: Borg) is a deduplicating backup program. Optionally, it supports compression and authenticated encryption.

Can you try to keep the lines under 80 characters?
