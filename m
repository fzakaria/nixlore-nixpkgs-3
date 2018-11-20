From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.35 -> 2.4.37
Date: Tue, 20 Nov 2018 03:03:34 +0000
Message-ID: <50819.c440120700@nixpkgs.nixlore.dev>
In-Reply-To: <50819@nixpkgs.nixlore.dev>
References: <50819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50819#issuecomment-440120700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50819&attempt_id=814d1e94-175e-4402-9eeb-6a765e580af8)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k6inaazsgb6035ncyg3d0f2ddzf4c23d-apache-httpd-2.4.37-man
gzipping man pages under /nix/store/k6inaazsgb6035ncyg3d0f2ddzf4c23d-apache-httpd-2.4.37-man/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k6inaazsgb6035ncyg3d0f2ddzf4c23d-apache-httpd-2.4.37-man
checking for references to /build/ in /nix/store/k6inaazsgb6035ncyg3d0f2ddzf4c23d-apache-httpd-2.4.37-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ypsl7p0nx9sfrarlbsflwsgrr7lllr7f-apache-httpd-2.4.37-doc
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ypsl7p0nx9sfrarlbsflwsgrr7lllr7f-apache-httpd-2.4.37-doc
checking for references to /build/ in /nix/store/ypsl7p0nx9sfrarlbsflwsgrr7lllr7f-apache-httpd-2.4.37-doc...
/nix/store/jksrq2j9kvi2l4qw91iccgsycyiw0z31-apache-httpd-2.4.37
```
