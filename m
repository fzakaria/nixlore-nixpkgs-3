From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.5 -> 4.9.6
Date: Fri, 20 Apr 2018 05:53:27 +0000
Message-ID: <39188.c382986256@nixpkgs.nixlore.dev>
In-Reply-To: <39188@nixpkgs.nixlore.dev>
References: <39188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39188#issuecomment-382986256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39188&attempt_id=9d06a6a0-28c8-4719-918e-9060df32294c)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97wm1cjgqd5ih45689h2xmqfv7ywv8bi-uftp-4.9.6/bin
patching script interpreter paths in /nix/store/97wm1cjgqd5ih45689h2xmqfv7ywv8bi-uftp-4.9.6
checking for references to /build in /nix/store/97wm1cjgqd5ih45689h2xmqfv7ywv8bi-uftp-4.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/zhifk3x0rd5c9fqk4blhnmcp93ci9329-uftp-4.9.6-man
gzipping man pages under /nix/store/zhifk3x0rd5c9fqk4blhnmcp93ci9329-uftp-4.9.6-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zhifk3x0rd5c9fqk4blhnmcp93ci9329-uftp-4.9.6-man
checking for references to /build in /nix/store/zhifk3x0rd5c9fqk4blhnmcp93ci9329-uftp-4.9.6-man...
/nix/store/97wm1cjgqd5ih45689h2xmqfv7ywv8bi-uftp-4.9.6
```
