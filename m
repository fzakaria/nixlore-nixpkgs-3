From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Thu, 25 Oct 2018 00:58:54 +0000
Message-ID: <48728.rc228006716@nixpkgs.nixlore.dev>
In-Reply-To: <48728.rc226870586@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.rc226870586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r228006716
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
> @@ -0,0 +1,89 @@
> [...]
> +            ;
> +
> +            [Networking]
> +            port = ${toString cfg.port}
> +
> +            [Debug]
> +            verbose = ${toString cfg.verbosity}
> +            silent = ${if cfg.silent then "true" else "false"}

Changed!
