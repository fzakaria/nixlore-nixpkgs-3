From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 02 Jul 2026 19:33:24 +0000
Message-ID: <525356.rc3515650575@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3515650575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702193324.zGqZHwdM-my_5oJFhUiqC_36jCLRE-3_sI0u_8CCexY@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# redis-tools
> +#smbclient smbclient-ng?
> +#snmpwalk
> +#svwar
> +#tnscmd10g

```suggestion
# smbclient smbclient-ng?
# snmpwalk
# svwar
# tnscmd10g
```
