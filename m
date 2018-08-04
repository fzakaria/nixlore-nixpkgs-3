From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse : unstable-2018-02-20 -> 0.1.103
Date: Sat, 04 Aug 2018 21:36:33 +0000
Message-ID: <44450.c410479104@nixpkgs.nixlore.dev>
In-Reply-To: <44450@nixpkgs.nixlore.dev>
References: <44450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44450#issuecomment-410479104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44450&attempt_id=c63598bc-c509-466f-9c8c-d856491d3c8f)

Attempted: squashfuse

Partial log (click to expand)
```
shrinking /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/bin/squashfuse_ll
shrinking /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/bin/squashfuse
shrinking /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/lib/libfuseprivate.so.0.0.0
shrinking /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/lib/libsquashfuse.so.0.0.0
gzipping man pages under /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/lib  /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103/bin
patching script interpreter paths in /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103
checking for references to /build in /nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103...
/nix/store/07cz5bsv33za90j9ncnszrh2zrwsg5vk-squashfuse-0.1.103
```
