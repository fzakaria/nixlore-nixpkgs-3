From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.23.0 -> 5.25.1
Date: Tue, 27 Feb 2018 14:45:57 +0000
Message-ID: <35854.c368901360@nixpkgs.nixlore.dev>
In-Reply-To: <35854@nixpkgs.nixlore.dev>
References: <35854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35854#issuecomment-368901360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35854&attempt_id=4e247b2d-d297-479b-b972-16661880f8cc)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-monit-5.25.1.drv-0/monit-5.25.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1
shrinking /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1/bin/monit
gzipping man pages under /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1/bin 
patching script interpreter paths in /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1
checking for references to /tmp/nix-build-monit-5.25.1.drv-0 in /nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1...
/nix/store/qphnal7xszj71fmmy0l2kvz2d3bqpw1x-monit-5.25.1
```
