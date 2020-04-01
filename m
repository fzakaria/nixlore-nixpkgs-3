From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Wed, 01 Apr 2020 19:09:35 +0000
Message-ID: <83529.rc401846410@nixpkgs.nixlore.dev>
In-Reply-To: <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev> <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#discussion_r401846410
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -0,0 +1,227 @@
> [...]
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xmlns:xi="http://www.w3.org/2001/XInclude"
> +         version="5.0"
> +         xml:id="module-borgbase">
> + <title>BorgBackup</title>
> +  <para>
> +  <emphasis>Source:</emphasis>
> +  <filename>modules/services/backup/rsnapshot.nix</filename>

```suggestion
  <filename>modules/services/backup/borgbackup.nix</filename>
```
Found a mistake here.
