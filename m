From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 15:51:56 +0000
Message-ID: <85862.rc419539006@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc419325140@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc419325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419539006
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -110,7 +110,7 @@ in
>          {
>            "mysite" = {
>              domain = "example.com";
> -            logFile = "/var/spool/nginx/logs/access.log";
> +            logFile = "/var/log/nginx/access.log";

Checked on test VM. Awstats correct workinfg with this changes.
