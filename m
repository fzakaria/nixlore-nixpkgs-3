From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 02 Jul 2026 19:32:47 +0000
Message-ID: <525356.rc3515647678@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3515647678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702193247.MzCFjpn6MJThwPILd9crciSVNAmouIFtyMxLxxBRUCY@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      }
> +  '';
> +
> +  pythonImportsCheck = [ "autorecon" ];
> +
> +  meta = {
> +    description = "AutoRecon is a multi-threaded network reconnaissance tool which performs automated enumeration of services. ";
> +    license = lib.licenses.gpl3;

Is this gpl3Plus or gpl3Only?
