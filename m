From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librem: 0.5.2 -> 0.5.3
Date: Tue, 24 Apr 2018 19:17:29 +0000
Message-ID: <39421.c384048452@nixpkgs.nixlore.dev>
In-Reply-To: <39421@nixpkgs.nixlore.dev>
References: <39421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39421#issuecomment-384048452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39421&attempt_id=e32fb3b4-9873-48e0-8036-cfc1e2c254a3)

Attempted: librem

Partial log (click to expand)
```
install -m 0755 librem.a /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3/lib
install -m 0644 librem.pc /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3
shrinking /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3/lib/librem.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3/lib
patching script interpreter paths in /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3
checking for references to /build in /nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3...
/nix/store/pbqy76av84hhkd45i0qsb1x5zdnms4al-librem-0.5.3
```
