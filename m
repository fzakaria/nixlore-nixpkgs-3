From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.1 -> 1.3
Date: Fri, 13 Apr 2018 09:39:36 +0000
Message-ID: <38877.c381082649@nixpkgs.nixlore.dev>
In-Reply-To: <38877@nixpkgs.nixlore.dev>
References: <38877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38877#issuecomment-381082649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38877&attempt_id=de35e0fa-2029-4477-8f53-edea877539ab)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/45zdq4lix4zpci2kqxks6cdi4i8rr2j7-radare2-cutter-1.3/bin/Cutter
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/45zdq4lix4zpci2kqxks6cdi4i8rr2j7-radare2-cutter-1.3/bin
patching script interpreter paths in /nix/store/45zdq4lix4zpci2kqxks6cdi4i8rr2j7-radare2-cutter-1.3
checking for references to /build in /nix/store/45zdq4lix4zpci2kqxks6cdi4i8rr2j7-radare2-cutter-1.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/lh9fc0qyf9cc5dz6d8hws6rrd75bazxk-radare2-2.5.0
/nix/store/45zdq4lix4zpci2kqxks6cdi4i8rr2j7-radare2-cutter-1.3
```
