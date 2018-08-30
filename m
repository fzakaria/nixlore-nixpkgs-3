From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.3 -> 0.12
Date: Thu, 30 Aug 2018 15:56:38 +0000
Message-ID: <45791.c417371081@nixpkgs.nixlore.dev>
In-Reply-To: <45791@nixpkgs.nixlore.dev>
References: <45791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45791#issuecomment-417371081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45791&attempt_id=791f61ce-f3a0-4d04-9b87-68012b9b52a7)

Attempted: umockdev

Partial log (click to expand)
```
shrinking /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/bin/umockdev-record
shrinking /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/bin/umockdev-run
shrinking /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/lib/libumockdev.so.0.3.0
shrinking /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/lib/libumockdev-preload.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/lib  /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/bin
patching script interpreter paths in /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12
/nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12...
/nix/store/ry0bvy4hfwl360qjcqrp7i6bnzwwcid4-umockdev-0.12
```
