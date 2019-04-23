From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 03:52:34 +0000
Message-ID: <55413.rc277510109@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277510109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/backup.sh b/nixos/modules/services/security/bitwarden_rs/backup.sh
> @@ -0,0 +1,17 @@
> +#!/usr/bin/env bash
> +
> +# Based on: https://github.com/dani-garcia/bitwarden_rs#backing-up-your-vault

That link appears to be outdated, it's here now: https://github.com/dani-garcia/bitwarden_rs/wiki/Backing-up-your-vault
