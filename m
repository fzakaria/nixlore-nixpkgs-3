From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sun, 14 Oct 2018 00:55:42 +0000
Message-ID: <48301.c429587409@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429587409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=793c5ddc-4ff0-470a-8d0b-5138ab03d554)

Attempted: monero, monero-gui, xmr-stak

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
shrinking /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin/xmr-stak
shrinking /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin/libxmrstak_opencl_backend.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0/bin
patching script interpreter paths in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
checking for references to /build in /nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0...
/nix/store/26i11fk4fzw7ljqklf2am0qb9wdlgpsr-monero-0.13.0.2
/nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2
/nix/store/mcp740gy83khanqj3x6hj9cfhigcdd92-xmr-stak-2.5.0
```
