From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.7.9 -> 1.8.4
Date: Sun, 04 Mar 2018 21:03:53 +0000
Message-ID: <36310.c370263844@nixpkgs.nixlore.dev>
In-Reply-To: <36310@nixpkgs.nixlore.dev>
References: <36310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36310#issuecomment-370263844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36310&attempt_id=3fee38e3-e452-4965-bcfe-3124abbd4599)

Partial log (click to expand)
```
moving /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/doc to /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4
shrinking /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/sbin/haproxy
gzipping man pages under /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/sbin 
patching script interpreter paths in /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4
checking for references to /tmp/nix-build-haproxy-1.8.4.drv-0 in /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4...
moving /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/sbin/* to /nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4/bin
/nix/store/vh158gs5y12g1rdd1dhbd1ng2mz1761s-haproxy-1.8.4
```
