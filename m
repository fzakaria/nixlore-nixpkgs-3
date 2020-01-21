From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: init at 4.4.0
Date: Tue, 21 Jan 2020 01:51:00 +0000
Message-ID: <78144.rc368779954@nixpkgs.nixlore.dev>
In-Reply-To: <78144.rc368776203@nixpkgs.nixlore.dev>
References: <78144@nixpkgs.nixlore.dev> <78144.rc368776203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78144#discussion_r368779954
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "4.4.0";
> +
> +  /* csd-power-manager.c:50:10: fatal error: csd-power-proxy.h: No such file or directory
> +   #include "csd-power-proxy.h"
> +            ^~~~~~~~~~~~~~~~~~~
> +  compilation terminated. */
> +
> +  # but this occurs only sometimes, so disabling parallel building

added comment with link to upstream issue
