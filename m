From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Sat, 14 Apr 2018 15:40:37 +0000
Message-ID: <38795.c381337875@nixpkgs.nixlore.dev>
In-Reply-To: <38795@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#issuecomment-381337875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38795&attempt_id=38a9ce63-ae9a-41b6-93c0-6340252555bc)

Attempted: cliquer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21
shrinking /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21/bin/cl
shrinking /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21/lib/libcliquer.so.1.0.21
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21/lib  /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21/bin
patching script interpreter paths in /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21
checking for references to /build in /nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21...
/nix/store/49ipw2yk5gj5gf6n2p8lcgr9sms2cjnn-cliquer-1.21
```
