From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: 0.1.2 -> 0.1.3
Date: Fri, 09 Mar 2018 21:40:33 +0000
Message-ID: <36695.c371952913@nixpkgs.nixlore.dev>
In-Reply-To: <36695@nixpkgs.nixlore.dev>
References: <36695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36695#issuecomment-371952913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36695&attempt_id=a75a80d6-4d91-4397-ab0a-40990916a9b0)

Partial log (click to expand)
```
shrinking /nix/store/wmy7k15x9q79cpi1a2rq2d6wzczs2ngr-soxr-0.1.3/lib/libsoxr-lsr.so.0.1.9
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wmy7k15x9q79cpi1a2rq2d6wzczs2ngr-soxr-0.1.3/lib 
patching script interpreter paths in /nix/store/wmy7k15x9q79cpi1a2rq2d6wzczs2ngr-soxr-0.1.3
checking for references to /tmp/nix-build-soxr-0.1.3.drv-0 in /nix/store/wmy7k15x9q79cpi1a2rq2d6wzczs2ngr-soxr-0.1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/1kkjwcjmxxsyssp0874hqjg1l8k1by83-soxr-0.1.3-doc
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1kkjwcjmxxsyssp0874hqjg1l8k1by83-soxr-0.1.3-doc
checking for references to /tmp/nix-build-soxr-0.1.3.drv-0 in /nix/store/1kkjwcjmxxsyssp0874hqjg1l8k1by83-soxr-0.1.3-doc...
/nix/store/wmy7k15x9q79cpi1a2rq2d6wzczs2ngr-soxr-0.1.3
```
