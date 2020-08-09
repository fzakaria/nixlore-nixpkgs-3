From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 09:56:13 +0000
Message-ID: <48740.rc467562553@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467169185@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467169185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467562553
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +          default = 2;
> +          description = "Mirakurun log level.";
> +        };
> +
> +        domainSocket = mkOption {
> +          type = with types; nullOr path;
> +          default = "/var/run/mirakurun/mirakurun.sock";
> +          description = "Path to domain socket used to communicate with Mirakurun.";

Fixed.
