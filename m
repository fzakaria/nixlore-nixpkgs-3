From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 13:58:50 +0000
Message-ID: <565378.rc4115610087@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.eb3790c727d2@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.eb3790c727d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115610087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927135850.4XwR5EA_dLlikx29XGhbbrz74EPxUrwBafmmpAZ4wjM@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +          pythonEnv
> +        ]
> +      } \
> +      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
> +  '';
> +
> +  # Only the CPU variant is guaranteed to run without a GPU/device present, so
> +  # restrict the smoke check to it. GPU variants are validated on real hardware.

```suggestion
  # Only the CPu variant can run without a GPU
```
