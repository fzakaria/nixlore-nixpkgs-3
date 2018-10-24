From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pylama: 7.5.5 -> 7.6.5
Date: Wed, 24 Oct 2018 08:08:50 +0000
Message-ID: <48971.c432555859@nixpkgs.nixlore.dev>
In-Reply-To: <48971@nixpkgs.nixlore.dev>
References: <48971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48971#issuecomment-432555859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48971&attempt_id=d477da97-1d5b-4fd8-9cc6-283dde3e7ed7)

Attempted: python36Packages.pylama

Partial log (click to expand)
```
Successfully installed pylama-7.6.5
/build/pylama-7.6.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5/lib  /nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5/bin
patching script interpreter paths in /nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5
checking for references to /build in /nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5...
wrapping `/nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5/bin/pylama'...
/nix/store/9p0fc1msaa4w1gg8q0bs383a0l5mx6vp-python3.6-pylama-7.6.5
```
