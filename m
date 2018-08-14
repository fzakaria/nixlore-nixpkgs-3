From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Tue, 14 Aug 2018 04:48:04 +0000
Message-ID: <45009.c412753575@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-412753575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=5a3fc659-33d6-4ff9-b237-2c301dc19e4b)

Attempted: ratpoints

Partial log (click to expand)
```
cp libratpoints.a /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4
shrinking /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4/bin/ratpoints
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4/lib  /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4
checking for references to /build in /nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4...
/nix/store/jds25d2ngbrwjz65qli884jhidn64byc-ratpoints-2.1.3.p4
```
