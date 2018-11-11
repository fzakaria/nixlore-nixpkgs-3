From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: 1.2.0 -> 1.4.8
Date: Sun, 11 Nov 2018 23:25:14 +0000
Message-ID: <50250.c437715312@nixpkgs.nixlore.dev>
In-Reply-To: <50250@nixpkgs.nixlore.dev>
References: <50250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50250#issuecomment-437715312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50250&attempt_id=5f9f671e-ced4-46fa-9021-3ed52f5cd193)

Attempted: notepadqq

Partial log (click to expand)
```
shrinking /nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8/lib/notepadqq/notepadqq-bin
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8/lib  /nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8/bin
patching script interpreter paths in /nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8
/nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8/bin/notepadqq: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/419ng8bw0xjg5y9xlr4j5pcxawr58d81-notepadqq-1.4.8
```
