From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 19:03:24 +0000
Message-ID: <34361.c373139052@nixpkgs.nixlore.dev>
In-Reply-To: <34361@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#issuecomment-373139052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34361&attempt_id=51e64f05-79f4-4c2d-8e8e-39c6589feb26)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-3.0.3
/build/doitlive-3.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3/lib  /nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3/bin
patching script interpreter paths in /nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3
checking for references to /build in /nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3...
wrapping `/nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3/bin/doitlive'...
/nix/store/jqyn5647qjdx1h10i776vpwqga9qzn00-doitlive-3.0.3
```
