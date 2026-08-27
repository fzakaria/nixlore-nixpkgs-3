From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 11:25:16 +0000
Message-ID: <525356.rc3871247268@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3871247268
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260827112516.hSPdwE6tChaIeCME_tMr1BVfT9FKpH7Ylhs7OQY7OOA@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  curl,
> +  smbmap,
> +  sslscan,
> +}:
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# redis-tools

```
$ nix-locate bin/redis-cli
valkey.out                                            0 s /nix/store/8wc8459cbbyb33pr2raaj8a8i2n16xdf-valkey-9.1.1/bin/redis-cli
redis.out                                       823,840 x /nix/store/6y66mmm6rxpj3c2mjimrryjlhlkik510-redis-8.8.1/bin/redis-cli
```
