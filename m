From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.33 -> 2.4.34
Date: Thu, 19 Jul 2018 00:37:16 +0000
Message-ID: <43788.c406116810@nixpkgs.nixlore.dev>
In-Reply-To: <43788@nixpkgs.nixlore.dev>
References: <43788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43788#issuecomment-406116810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43788&attempt_id=05cbe9cb-40e1-45a2-9cbf-bdbf849489ac)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/86v6i0rckp8fqmairssibl81ddcl4jzc-apache-httpd-2.4.34-man
gzipping man pages under /nix/store/86v6i0rckp8fqmairssibl81ddcl4jzc-apache-httpd-2.4.34-man/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/86v6i0rckp8fqmairssibl81ddcl4jzc-apache-httpd-2.4.34-man
checking for references to /build in /nix/store/86v6i0rckp8fqmairssibl81ddcl4jzc-apache-httpd-2.4.34-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/8vfxifg047gq9cfjwxxc16859nyzs70z-apache-httpd-2.4.34-doc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8vfxifg047gq9cfjwxxc16859nyzs70z-apache-httpd-2.4.34-doc
checking for references to /build in /nix/store/8vfxifg047gq9cfjwxxc16859nyzs70z-apache-httpd-2.4.34-doc...
/nix/store/hgjz1ci2kckg543fzs37h2wn780r2sii-apache-httpd-2.4.34
```
