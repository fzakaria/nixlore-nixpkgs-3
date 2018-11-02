From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: 1.4.2 -> 2.0.4
Date: Fri, 02 Nov 2018 18:07:48 +0000
Message-ID: <49651.c435463287@nixpkgs.nixlore.dev>
In-Reply-To: <49651@nixpkgs.nixlore.dev>
References: <49651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49651#issuecomment-435463287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49651&attempt_id=3830ebf8-3671-411a-82cf-b8b4dd7233e2)

Attempted: picard

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4
shrinking /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4/lib/python3.6/site-packages/picard/util/_astrcmp.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4/lib  /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4/bin
patching script interpreter paths in /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4
checking for references to /build in /nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4...
wrapping `/nix/store/xpj4kqgbza9ps8hy1h5czbdnarq9qdnf-picard-2.0.4/bin/picard'...
postPatchMkspecs
```
