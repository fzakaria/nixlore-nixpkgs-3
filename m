From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.5.24 -> 4.6.2
Date: Sat, 17 Mar 2018 07:27:59 +0000
Message-ID: <37225.c373900767@nixpkgs.nixlore.dev>
In-Reply-To: <37225@nixpkgs.nixlore.dev>
References: <37225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37225#issuecomment-373900767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37225&attempt_id=b822eb41-3cb3-47e5-b8db-388fc2d253a7)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/qrf5ka5fivacf80xzaz226pzz2lacwl9-apache-httpd-2.4.29/modules'
chmod 755 /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2
shrinking /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2/modules/mod_wsgi.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2
checking for references to /build in /nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2...
/nix/store/c5q74ipv6p7mwri4p0ab0x32b76kfa2n-mod_wsgi-4.6.2
```
