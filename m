From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssocr: init at 2018-08-11
Date: Sat, 29 Sep 2018 06:00:08 +0000
Message-ID: <47287.c425618949@nixpkgs.nixlore.dev>
In-Reply-To: <47287@nixpkgs.nixlore.dev>
References: <47287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47287#issuecomment-425618949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47287&attempt_id=bb381f02-fdd2-4b8c-b962-94baedecdc46)

Attempted: ssocr

Partial log (click to expand)
```
install -m 0644 AUTHORS COPYING INSTALL README THANKS /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11/share/doc/ssocr
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11
shrinking /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11/bin/ssocr
gzipping man pages under /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11/bin
patching script interpreter paths in /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11
checking for references to /build in /nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11...
/nix/store/kl9fzmx753b57kkxr9c97wpqmq1g8js6-ssocr-unstable-2018-08-11
```
