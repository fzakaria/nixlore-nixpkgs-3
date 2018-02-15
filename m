From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpc: init at version 20070122
Date: Thu, 15 Feb 2018 15:28:59 +0000
Message-ID: <34965.c365961858@nixpkgs.nixlore.dev>
In-Reply-To: <34965@nixpkgs.nixlore.dev>
References: <34965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34965#issuecomment-365961858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34965&attempt_id=97d8b8b8-2821-415b-9cfe-015d7c045ee8)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017
shrinking /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017/bin/cap32
gzipping man pages under /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017/bin
patching script interpreter paths in /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017
checking for references to /build in /nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017...
/nix/store/awgw4sqfxkfq0rvxwcwd92k8cazbs204-caprice32-02102017
/nix/store/zva8ybhrf2kwsizc1vl1xcwpqpg85b90-xcpc-20070122
```
