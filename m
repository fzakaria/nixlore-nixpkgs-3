From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttersink: move out of pythonPackages
Date: Thu, 30 Aug 2018 13:25:52 +0000
Message-ID: <45783.c417318341@nixpkgs.nixlore.dev>
In-Reply-To: <45783@nixpkgs.nixlore.dev>
References: <45783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45783#issuecomment-417318341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45783&attempt_id=9c6d78f0-6e22-4603-96af-2d2adecb6a47)

Attempted: buttersink

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9/lib  /nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9/bin
patching script interpreter paths in /nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9
/nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9/bin/checksumdir: interpreter directive changed from " /bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9...
wrapping `/nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9/bin/btrfslist'...
wrapping `/nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9/bin/buttersink'...
/nix/store/3z3zapdvz3hzb0bj4nqc0m1lrfcnh31g-buttersink-0.6.9
```
