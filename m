From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.5.24 -> 4.6.2
Date: Sat, 17 Mar 2018 07:28:14 +0000
Message-ID: <37225.c373900785@nixpkgs.nixlore.dev>
In-Reply-To: <37225@nixpkgs.nixlore.dev>
References: <37225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37225#issuecomment-373900785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37225&attempt_id=7e461f35-87dd-47b3-b5c5-41af78a55f60)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/y0ka2p01cvdmc2kmib2v14snz14mxqhz-apache-httpd-2.4.29/modules'
chmod 755 /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2
shrinking /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2/modules/mod_wsgi.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2
checking for references to /build in /nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2...
/nix/store/yrxgczkl9zd0jjrn72qjx818ciqvci55-mod_wsgi-4.6.2
```
