From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.48-2 -> 0.49-0
Date: Mon, 01 Oct 2018 07:44:41 +0000
Message-ID: <47505.c425817117@nixpkgs.nixlore.dev>
In-Reply-To: <47505@nixpkgs.nixlore.dev>
References: <47505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47505#issuecomment-425817117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47505&attempt_id=d5f51167-6c16-4f0b-82ec-fa927674bf65)

Attempted: puredata

Partial log (click to expand)
```
shrinking /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/lib/pd/extra/bonk~/bonk~.pd_linux
shrinking /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/lib/pd/extra/bob~/bob~.pd_linux
shrinking /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/lib/pd/bin/pd-watchdog
gzipping man pages under /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/lib  /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/bin
patching script interpreter paths in /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0
/nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/bin/pd-gui: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0/lib/pd/tcl/pd-gui.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/glk62l2fjjbdj4f7kr8k6v8nkng0wvjz-puredata-0.49-0...
```
