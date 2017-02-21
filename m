From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sway: module
Date: Tue, 21 Feb 2017 04:43:50 +0000
Message-ID: <23030.rc102131620@nixpkgs.nixlore.dev>
In-Reply-To: <23030.patch.38b00a84dd71@nixpkgs.nixlore.dev>
References: <23030@nixpkgs.nixlore.dev> <23030.patch.38b00a84dd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23030#discussion_r102131620
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -542,6 +542,7 @@
>    ./services/web-servers/apache-httpd/default.nix
>    ./services/web-servers/caddy.nix
>    ./services/web-servers/fcgiwrap.nix
> +  ./services/web-servers/hiawatha.nix

This line shouldn't be part of this PR,
