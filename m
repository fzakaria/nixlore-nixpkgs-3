From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 11:23:43 +0000
Message-ID: <525356.rc3871237077@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3871237077
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260827112343.d20fjrGkp6bqcSbeh_IuKaggrGFPx_r7ra_FSYrcrMM@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  sslscan,
> +}:
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?
> +# snmpwalk

```
$ nix-locate bin/snmpwalk
net-snmp.bin                                     21,488 x /nix/store/s4qk35irdiqna4x2mkhgg2q6b3fx1wz5-net-snmp-5.9.5.2-bin/bin/snmpwalk
```
