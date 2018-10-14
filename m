From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.7 -> 2.5.0
Date: Sun, 14 Oct 2018 00:14:22 +0000
Message-ID: <48346.c429585810@nixpkgs.nixlore.dev>
In-Reply-To: <48346@nixpkgs.nixlore.dev>
References: <48346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48346#issuecomment-429585810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48346&attempt_id=6f6468f3-d439-4e9f-b3e7-70ef3704910c)

Attempted: xmr-stak

Partial log (click to expand)
```
-- Installing: /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin/libxmrstak_opencl_backend.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
shrinking /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin/xmr-stak
shrinking /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin/libxmrstak_opencl_backend.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin
patching script interpreter paths in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
checking for references to /build in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0...
/nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
```
