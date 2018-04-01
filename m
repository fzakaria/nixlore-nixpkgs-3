From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.2 -> 4.6.3
Date: Sun, 01 Apr 2018 01:55:10 +0000
Message-ID: <38278.c377736915@nixpkgs.nixlore.dev>
In-Reply-To: <38278@nixpkgs.nixlore.dev>
References: <38278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38278#issuecomment-377736915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38278&attempt_id=e5b3c51e-921e-478e-968e-5082179aea0b)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/byy9na6mlin286mqfhp1xgys7gv4qqy3-apache-httpd-2.4.33/modules'
chmod 755 /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3
shrinking /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3/modules/mod_wsgi.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3
checking for references to /build in /nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3...
/nix/store/m672imbqy0bqkh8sa2y49f3yjqd9clnz-mod_wsgi-4.6.3
```
