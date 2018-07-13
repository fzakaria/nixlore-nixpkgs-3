From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.36 -> 0.9.37
Date: Fri, 13 Jul 2018 01:58:34 +0000
Message-ID: <43451.c404702582@nixpkgs.nixlore.dev>
In-Reply-To: <43451@nixpkgs.nixlore.dev>
References: <43451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43451#issuecomment-404702582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43451&attempt_id=e0c1b06a-bfbf-4a13-9932-c57504139824)

Attempted: tevent

Partial log (click to expand)
```
'install' finished successfully (0.595s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37
shrinking /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37/lib/libtevent.so.0.9.37
shrinking /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37/lib/python2.7/site-packages/_tevent.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37/lib
patching script interpreter paths in /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37
checking for references to /build in /nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37...
/nix/store/gs42zp9v7p5b9mjqpn4w0ia48c1sqvr7-tevent-0.9.37
```
