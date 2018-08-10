From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: update and add libnl support
Date: Fri, 10 Aug 2018 10:54:56 +0000
Message-ID: <44861.c412049215@nixpkgs.nixlore.dev>
In-Reply-To: <44861@nixpkgs.nixlore.dev>
References: <44861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44861#issuecomment-412049215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44861&attempt_id=69299de5-7108-4d42-88a8-808b1267c97b)

Attempted: polybar

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1
shrinking /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1/bin/polybar-msg
shrinking /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1/bin/polybar
gzipping man pages under /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1/bin
patching script interpreter paths in /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1
checking for references to /build in /nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1...
/nix/store/ncadw3fz1yb11w0v5balffhj8q2ir2hx-polybar-3.2.1
```
