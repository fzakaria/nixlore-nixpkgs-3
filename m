From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.48-0 -> 0.48-2
Date: Tue, 04 Sep 2018 21:39:25 +0000
Message-ID: <46065.c418526927@nixpkgs.nixlore.dev>
In-Reply-To: <46065@nixpkgs.nixlore.dev>
References: <46065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46065#issuecomment-418526927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46065&attempt_id=570239d4-e45d-4411-bc71-b52838b4a41d)

Attempted: puredata

Partial log (click to expand)
```
shrinking /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/lib/pd/extra/bob~/bob~.pd_linux
shrinking /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/lib/pd/bin/pd-watchdog
gzipping man pages under /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/lib  /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/bin
patching script interpreter paths in /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2
/nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/bin/pd-gui: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2/lib/pd/tcl/pd-gui.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2...
/nix/store/5kvq8xs3rw7vm4n9jv5a4jj25qkkw85k-puredata-0.48-2
```
