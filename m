From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: enable building on darwin
Date: Thu, 01 Feb 2018 10:30:39 +0000
Message-ID: <34488.c362224513@nixpkgs.nixlore.dev>
In-Reply-To: <34488@nixpkgs.nixlore.dev>
References: <34488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34488#issuecomment-362224513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34488&attempt_id=none)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin
shrinking /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin/bin/.buildkite-agent-wrapped
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin/libexec  /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin/bin
patching script interpreter paths in /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin
checking for references to /build in /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin...
wrapper script /nix/store/xi4f9mm0ax2dqjbqgr9n2gx7wqhcs3g2-buildkite-agent-2.6.6-bin/bin/buildkite-agent contains a forbidden reference to /build
builder for '/nix/store/dshgwh9m9dc3xn5f6cgl81cawyw5sd2i-buildkite-agent-2.6.6.drv' failed with exit code 1
error: build of '/nix/store/dshgwh9m9dc3xn5f6cgl81cawyw5sd2i-buildkite-agent-2.6.6.drv' failed
```
