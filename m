From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.4 -> 4.6.5
Date: Sat, 10 Nov 2018 19:10:56 +0000
Message-ID: <50204.c437612345@nixpkgs.nixlore.dev>
In-Reply-To: <50204@nixpkgs.nixlore.dev>
References: <50204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50204#issuecomment-437612345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50204&attempt_id=6cdd7d93-9e5f-4110-9092-c5577ed78e1a)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/m27jcldkvhap4gd2ybkx85jxny93qbva-apache-httpd-2.4.35/modules'
chmod 755 /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5
shrinking /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5/modules/mod_wsgi.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5
checking for references to /build in /nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5...
/nix/store/h7xyfiwp68qypla4ysk99ack7vh3vpwp-mod_wsgi-4.6.5
```
