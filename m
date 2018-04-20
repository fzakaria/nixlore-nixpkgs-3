From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.3 -> 4.6.4
Date: Fri, 20 Apr 2018 19:52:12 +0000
Message-ID: <39278.c383204296@nixpkgs.nixlore.dev>
In-Reply-To: <39278@nixpkgs.nixlore.dev>
References: <39278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39278#issuecomment-383204296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39278&attempt_id=6dbc082c-69ab-4e54-83f9-f5958b299f87)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/bgwc7rqq3jmby9bmryqzy116hx8f43i4-apache-httpd-2.4.33/modules'
chmod 755 /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4
shrinking /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4/modules/mod_wsgi.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4
checking for references to /build in /nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4...
/nix/store/8ch5hgqkr64ncbj95zzmrc1137wadh95-mod_wsgi-4.6.4
```
