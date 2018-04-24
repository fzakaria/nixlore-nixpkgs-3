From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.6.0 -> 1.7.0
Date: Tue, 24 Apr 2018 17:10:31 +0000
Message-ID: <39410.c384009371@nixpkgs.nixlore.dev>
In-Reply-To: <39410@nixpkgs.nixlore.dev>
References: <39410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39410#issuecomment-384009371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39410&attempt_id=730bd747-b29d-4cf5-945c-f4445b1700dd)

Attempted: openfortivpn

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0
shrinking /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0/bin/openfortivpn
gzipping man pages under /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0/bin
patching script interpreter paths in /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0
checking for references to /build in /nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0...
/nix/store/n1qbslgz39p6jvrw9xgyjayi60h092d6-openfortivpn-1.7.0
```
