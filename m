From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: Add darwin support
Date: Fri, 10 Aug 2018 07:52:38 +0000
Message-ID: <44850.c412005595@nixpkgs.nixlore.dev>
In-Reply-To: <44850@nixpkgs.nixlore.dev>
References: <44850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44850#issuecomment-412005595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44850&attempt_id=a90c0e0c-b266-457a-8e02-91f578c1087b)

Attempted: lcalc

Partial log (click to expand)
```
install -m 644 -t /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23/include/libLfunction ../include/*.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23
shrinking /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23/lib/libLfunction.so
shrinking /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23/bin/lcalc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23/lib  /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23/bin
patching script interpreter paths in /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23
checking for references to /build in /nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23...
/nix/store/3xq7xc5pqw8sj04gc6wwp78kqz9wj8aa-lcalc-1.23
```
