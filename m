From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: fix build
Date: Wed, 01 May 2019 16:01:04 +0000
Message-ID: <60590.r232632538@nixpkgs.nixlore.dev>
In-Reply-To: <60590@nixpkgs.nixlore.dev>
References: <60590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60590#pullrequestreview-232632538
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Local nix-review succeeds
```shell
2 package were build:
buck pyre
```

Build log excerpt
```shell
[...]
BUILT 24/1535 JOBS 0.1s //third-party/java/asm:asm-commons
BUILT 25/1535 JOBS 0.1s //third-party/java/j2objc:j2objc-annotations
BUILT 26/1535 JOBS 0.1s //third-party/java/asm:asm-tree
BUILT 27/1535 JOBS 0.1s //third-party/java/asm:asm-util
BUILT 28/1535 JOBS 0.0s //third-party/java/asm:asm-analysis
BUILT 29/1535 JOBS 0.0s //third-party/java/asm:asm-jar
BUILT 30/1535 JOBS 0.1s //third-party/java/plexus:plexus-utils
BUILT 31/1535 JOBS 0.8s //src/com/facebook/buck/features/python:pex
BUILT 32/1535 JOBS 0.2s //third-party/java/asm:asm-tree#class-abi
BUILT 33/1535 JOBS 0.0s //third-party/java/j2objc:j2objc-annotations#class-abi
BUILT 34/1535 JOBS 0.3s //third-party/java/plexus:plexus-utils#class-abi
BUILT 35/1535 JOBS 0.0s //third-party/java/asm:asm-util#class-abi
BUILT 36/1535 JOBS 0.2s //third-party/java/jacoco:report#class-abi
BUILT 37/1535 JOBS 0.1s //third-party/java/asm:asm-jar#class-abi
BUILT 38/1535 JOBS 0.0s //third-party/java/asm:asm-commons#class-abi
[...]
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
