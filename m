From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 16:21:39 +0000
Message-ID: <38624.c379810042@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379810042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=896b8584-cb26-4171-8871-14d8abbef803)

Attempted: darwin.gdb

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
unpacking source archive /nix/store/ij29adpy36ma06kcxs4hicg1gb1rc5lg-Security-55471.14.18.tar.gz
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
dtrace: failed to compile script lib/security_codesigning.d: Preprocessor failed to process input program
builder for '/nix/store/1gz94zcgrb6vlzf0qi9pa19d283xdmr3-libsecurity_codesigning-osx-10.7.5.drv' failed with exit code 1
cannot build derivation '/nix/store/q3i5r8m5qa004ivsr0ffc9a1x01nl5aj-security_systemkeychain-osx-10.10.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/057ysarrh0iaxj23gvfkw4v0cvkvkiap-codesign.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/057ysarrh0iaxj23gvfkw4v0cvkvkiap-codesign.drv' failed
```
