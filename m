From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Thu, 16 Aug 2018 21:03:08 +0000
Message-ID: <45154.c413683997@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-413683997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=5ca2589c-1e61-4c03-96f1-ebb6c169e376)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5
shrinking /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/bin/rpcinfo
shrinking /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/sbin/rpcbind
gzipping man pages under /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/bin  /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5
checking for references to /build in /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5...
moving /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/sbin/* to /nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5/bin
/nix/store/k0fnkl5f6i2l4cqxx2j0ghrjaxzgk4jc-rpcbind-1.2.5
```
