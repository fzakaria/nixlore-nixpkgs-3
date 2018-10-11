From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] apacheHttpd: 2.4.33 -> 2.4.35
Date: Thu, 11 Oct 2018 21:51:54 +0000
Message-ID: <48238.c429131501@nixpkgs.nixlore.dev>
In-Reply-To: <48238@nixpkgs.nixlore.dev>
References: <48238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48238#issuecomment-429131501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48238&attempt_id=b1dea1dc-dc33-48f2-8f36-b30fed906b52)

Attempted: apacheHttpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/gdpb5k35hy5kpr0yhjb8y3zw6gmcddpk-apache-httpd-2.4.35-dev
/nix/store/gdpb5k35hy5kpr0yhjb8y3zw6gmcddpk-apache-httpd-2.4.35-dev/share/build/config.nice: interpreter directive changed from " /bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/gdpb5k35hy5kpr0yhjb8y3zw6gmcddpk-apache-httpd-2.4.35-dev/share/build/instdso.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/gdpb5k35hy5kpr0yhjb8y3zw6gmcddpk-apache-httpd-2.4.35-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
gzipping man pages under /nix/store/kqblxbr9ypf1k2cj867z8iqg4xxy6h8f-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/yjliwlfl3jlivmysq7372cxw4p42h92v-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kqblxbr9ypf1k2cj867z8iqg4xxy6h8f-apache-httpd-2.4.35-man
strip is /nix/store/yjliwlfl3jlivmysq7372cxw4p42h92v-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/n2rvzqn5jvw3ld4s5d28p45l01277jk7-apache-httpd-2.4.35-doc
/nix/store/qbn5fbf6zhh16707b31gf2068fmrgm50-apache-httpd-2.4.35
```
