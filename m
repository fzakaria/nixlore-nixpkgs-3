From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.0.1.4 -> 4.1.0.0
Date: Fri, 20 Apr 2018 06:43:18 +0000
Message-ID: <39192.c382996547@nixpkgs.nixlore.dev>
In-Reply-To: <39192@nixpkgs.nixlore.dev>
References: <39192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39192#issuecomment-382996547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39192&attempt_id=f2cb0ce9-426a-4b37-a969-57c69664d45a)

Attempted: rocksndiamonds

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rocksndiamonds-4.1.0.0/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0
shrinking /nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0/bin/rocksndiamonds
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0/bin
patching script interpreter paths in /nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0
checking for references to /build in /nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0...
/nix/store/i857w0krqx43hdkv8jxgp910x8dxjg6f-rocksndiamonds-4.1.0.0
```
