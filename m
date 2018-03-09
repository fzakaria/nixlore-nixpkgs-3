From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 1.1.7 -> 1.1.9
Date: Fri, 09 Mar 2018 06:46:08 +0000
Message-ID: <36609.c371728224@nixpkgs.nixlore.dev>
In-Reply-To: <36609@nixpkgs.nixlore.dev>
References: <36609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36609#issuecomment-371728224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36609&attempt_id=01e887de-f96e-4c3b-a002-48bcab9f6eec)

Partial log (click to expand)
```
-- Installing: /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9/include/mysql_driver.h
-- Installing: /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9/include/mysql_error.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9
shrinking /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9/lib/libmysqlcppconn.so.7.1.1.9
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9/lib
patching script interpreter paths in /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9
checking for references to /build in /nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9...
/nix/store/fmaw7sjmaanqh9xlxhqmp0lsbgz6bn1q-libmysqlconnectorcpp-1.1.9
```
