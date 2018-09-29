From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssocr: init at 2018-08-11
Date: Sat, 29 Sep 2018 05:59:41 +0000
Message-ID: <47287.c425618925@nixpkgs.nixlore.dev>
In-Reply-To: <47287@nixpkgs.nixlore.dev>
References: <47287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47287#issuecomment-425618925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47287&attempt_id=58ef6894-22e2-42d3-803c-4e244d9a27cb)

Attempted: ssocr

Partial log (click to expand)
```
install -m 0644 AUTHORS COPYING INSTALL README THANKS /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11/share/doc/ssocr
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11
shrinking /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11/bin/ssocr
gzipping man pages under /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11/bin
patching script interpreter paths in /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11
checking for references to /build in /nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11...
/nix/store/6kj2h0h08j8sfgb5aksqxrxycpqh2gs7-ssocr-unstable-2018-08-11
```
