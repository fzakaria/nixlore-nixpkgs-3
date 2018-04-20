From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.3 -> 4.6.4
Date: Fri, 20 Apr 2018 19:51:37 +0000
Message-ID: <39278.c383204120@nixpkgs.nixlore.dev>
In-Reply-To: <39278@nixpkgs.nixlore.dev>
References: <39278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39278#issuecomment-383204120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39278&attempt_id=cfcea567-6316-4829-8520-b83fa70750f9)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/5cgnvr5k1s7kvbm9r1cxvm46r2fvx2h9-apache-httpd-2.4.33/modules'
chmod 755 /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4
shrinking /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4/modules/mod_wsgi.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4
checking for references to /build in /nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4...
/nix/store/q2skhgd8vwbrff24z9v979h92dwnza35-mod_wsgi-4.6.4
```
