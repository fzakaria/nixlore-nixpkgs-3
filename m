From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 20:20:01 +0000
Message-ID: <47493.c425554544@nixpkgs.nixlore.dev>
In-Reply-To: <47493@nixpkgs.nixlore.dev>
References: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493#issuecomment-425554544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47493&attempt_id=bf9f789f-67ff-4b13-80bd-68e2d20dbfca)

Attempted: libgaminggear, roccat-tools

Partial log (click to expand)
```
shrinking /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/lib/libroccatarvo.so.5.7.0
shrinking /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/lib/libroccatwidget.so.5.7.0
shrinking /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/lib/libroccat.so.5.7.0
gzipping man pages under /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/lib  /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0/bin
patching script interpreter paths in /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0
checking for references to /build in /nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0...
/nix/store/g2xjhq3knj06swiaihac0qcv1m800652-libgaminggear-0.15.1-dev
/nix/store/j2qdbql9q3nn9fki1ajgqmkk67ixxg90-roccat-tools-5.7.0
```
