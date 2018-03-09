From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 16:17:06 +0000
Message-ID: <36593.c371859877@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371859877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=82270fc1-e3d0-4f11-8013-7ae7e39e09fd)

Partial log (click to expand)
```
mkdir -p -- /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6/share/man/el/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6
shrinking /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6/share/man/
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6/lib  /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6/bin 
patching script interpreter paths in /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6
checking for references to /tmp/nix-build-help2man-1.47.6.drv-0 in /nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6...
/nix/store/gl8h3jis6rk7n5jmvxjin1hx6ymbgwp0-help2man-1.47.6
```
