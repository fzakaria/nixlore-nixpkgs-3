From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 3.5 -> 4.5.24
Date: Tue, 27 Feb 2018 14:46:12 +0000
Message-ID: <35855.c368901441@nixpkgs.nixlore.dev>
In-Reply-To: <35855@nixpkgs.nixlore.dev>
References: <35855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35855#issuecomment-368901441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35855&attempt_id=e547d853-b49f-4c16-ba7b-3c4414f24217)

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/n409rznkz6ikisz1qi0rjqwn3r3kbjbm-apache-httpd-2.4.29/modules'
chmod 755 /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24
shrinking /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24/modules/mod_wsgi.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24
checking for references to /tmp/nix-build-mod_wsgi-4.5.24.drv-0 in /nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24...
/nix/store/3a7nb1vrk4hfj3rarl1rfh319pab7j5i-mod_wsgi-4.5.24
```
