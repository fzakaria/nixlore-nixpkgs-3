From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.5.1 -> 2.6.0
Date: Wed, 28 Mar 2018 12:59:58 +0000
Message-ID: <37997.c376877513@nixpkgs.nixlore.dev>
In-Reply-To: <37997@nixpkgs.nixlore.dev>
References: <37997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37997#issuecomment-376877513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37997&attempt_id=e904471a-434d-4b12-9701-539c8e8bd2a7)

Attempted: jbake

Partial log (click to expand)
```
'lib/icu4j-58.1.jar' -> '/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/lib/icu4j-58.1.jar'
'lib/stax-api-1.0-2.jar' -> '/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/lib/stax-api-1.0-2.jar'
'lib/jackson-annotations-2.6.0.jar' -> '/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/lib/jackson-annotations-2.6.0.jar'
'lib/jackson-core-2.6.0.jar' -> '/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/lib/jackson-core-2.6.0.jar'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/lib  /nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/bin
patching script interpreter paths in /nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0
/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0/bin/jbake: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/bk803ag9sx4s5qhiy2l8b55yrj7i4spm-jbake-2.6.0
```
