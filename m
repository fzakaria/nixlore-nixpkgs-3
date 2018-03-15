From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.8 -> 1.9
Date: Thu, 15 Mar 2018 17:15:42 +0000
Message-ID: <37125.c373454487@nixpkgs.nixlore.dev>
In-Reply-To: <37125@nixpkgs.nixlore.dev>
References: <37125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37125#issuecomment-373454487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37125&attempt_id=0d602b13-1115-4a1e-8020-fc5863d73122)

Attempted: time

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9/bin'
  /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c time '/nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9/bin'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9/share/info'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ./doc/time.info '/nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9/share/info'
make[2]: Leaving directory '/private/tmp/nix-build-time-1.9.drv-0/time-1.9'
make[1]: Leaving directory '/private/tmp/nix-build-time-1.9.drv-0/time-1.9'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9/bin
patching script interpreter paths in /nix/store/1g5kqrbayl8721qs2mbihcc9446mq2x8-time-1.9
```
