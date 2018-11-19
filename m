From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Mon, 19 Nov 2018 21:56:40 +0000
Message-ID: <48960.c440055991@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#issuecomment-440055991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48960&attempt_id=61d1571e-098a-44f2-b74f-6330e10be88f)

Attempted: fmt

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kd8ji5p3s643fb520khp7nl5j5z1gfp0-fmt-5.2.1/lib
patching script interpreter paths in /nix/store/kd8ji5p3s643fb520khp7nl5j5z1gfp0-fmt-5.2.1
checking for references to /build in /nix/store/kd8ji5p3s643fb520khp7nl5j5z1gfp0-fmt-5.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/183q3v20c0g44x30z3zwr474py98iy6g-fmt-5.2.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/183q3v20c0g44x30z3zwr474py98iy6g-fmt-5.2.1-dev/lib
patching script interpreter paths in /nix/store/183q3v20c0g44x30z3zwr474py98iy6g-fmt-5.2.1-dev
checking for references to /build in /nix/store/183q3v20c0g44x30z3zwr474py98iy6g-fmt-5.2.1-dev...
/nix/store/kd8ji5p3s643fb520khp7nl5j5z1gfp0-fmt-5.2.1
```
