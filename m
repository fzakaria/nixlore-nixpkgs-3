From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: add output "unbundled" for individual certificates
Date: Sat, 10 Mar 2018 23:35:32 +0000
Message-ID: <35588.c372076101@nixpkgs.nixlore.dev>
In-Reply-To: <35588@nixpkgs.nixlore.dev>
References: <35588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35588#issuecomment-372076101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35588&attempt_id=99a92798-7083-4900-b314-152c9c524256)

Attempted: cacert

Partial log (click to expand)
```
'thawte_Primary_Root_CA_-_G3.crt' -> '/nix/store/bxggpgnih28jrhi5v610rmkdqq82lz1b-nss-cacert-3.34.1-unbundled/etc/ssl/certs/thawte_Primary_Root_CA_-_G3.crt'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/32xjwa8nf84sipbz8f92x7qxrykjvcf5-nss-cacert-3.34.1
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/32xjwa8nf84sipbz8f92x7qxrykjvcf5-nss-cacert-3.34.1
checking for references to /tmp/nix-build-nss-cacert-3.34.1.drv-0 in /nix/store/32xjwa8nf84sipbz8f92x7qxrykjvcf5-nss-cacert-3.34.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/bxggpgnih28jrhi5v610rmkdqq82lz1b-nss-cacert-3.34.1-unbundled
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bxggpgnih28jrhi5v610rmkdqq82lz1b-nss-cacert-3.34.1-unbundled
checking for references to /tmp/nix-build-nss-cacert-3.34.1.drv-0 in /nix/store/bxggpgnih28jrhi5v610rmkdqq82lz1b-nss-cacert-3.34.1-unbundled...
```
