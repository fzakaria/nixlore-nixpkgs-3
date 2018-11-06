From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Tue, 06 Nov 2018 06:28:32 +0000
Message-ID: <49815.c436145105@nixpkgs.nixlore.dev>
In-Reply-To: <49815@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#issuecomment-436145105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49815&attempt_id=41e4d22d-b4ee-412f-809f-463478722780)

Attempted: gocode, gocode-gomod

Partial log (click to expand)
```
checking for references to /build in /nix/store/1l6xa9angm47jsi0ipaap8yzqsm9dp2d-gocode-gomod-unstable-2018-10-16-bin...
shrinking /nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin/bin/gocode
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin/bin
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin
checking for references to /build in /nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/z5iay2slghni7982p78a1knwc4plh16m-gocode-unstable-2018-11-05-bin
/nix/store/1l6xa9angm47jsi0ipaap8yzqsm9dp2d-gocode-gomod-unstable-2018-10-16-bin
```
