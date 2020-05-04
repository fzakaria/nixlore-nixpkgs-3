From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 09:51:31 +0000
Message-ID: <85862.rc419325140@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.9f099143bc02@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.9f099143bc02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419325140
X-GitHub-Login: flokli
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

Do we have an awstats NixOS VM test? Did you manually test it still works?
