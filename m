From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.11 -> 1.13
Date: Fri, 26 Oct 2018 10:25:05 +0000
Message-ID: <48920.c433362967@nixpkgs.nixlore.dev>
In-Reply-To: <48920@nixpkgs.nixlore.dev>
References: <48920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48920#issuecomment-433362967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48920&attempt_id=bce5bb0d-5758-4078-a0e0-6a331f20b6be)

Attempted: cloud-sql-proxy

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin
shrinking /nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin/bin/cloud_sql_proxy
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin/bin
patching script interpreter paths in /nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin
checking for references to /build in /nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/2zyyrhd51zhwy1p7gys1svrjml7wpyjg-cloud-sql-proxy-1.13-bin
```
