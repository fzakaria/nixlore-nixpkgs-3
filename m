From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.0 -> 2.6.1
Date: Fri, 20 Apr 2018 11:26:30 +0000
Message-ID: <39222.c383067308@nixpkgs.nixlore.dev>
In-Reply-To: <39222@nixpkgs.nixlore.dev>
References: <39222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39222#issuecomment-383067308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39222&attempt_id=4210c158-5d50-4aec-867d-2a8813789587)

Attempted: jbake

Partial log (click to expand)
```
'lib/asm-analysis-5.0.3.jar' -> '/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/lib/asm-analysis-5.0.3.jar'
'lib/asm-util-5.0.3.jar' -> '/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/lib/asm-util-5.0.3.jar'
'lib/asm-tree-5.0.3.jar' -> '/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/lib/asm-tree-5.0.3.jar'
'lib/asm-5.0.3.jar' -> '/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/lib/asm-5.0.3.jar'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/lib  /nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/bin
patching script interpreter paths in /nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1
/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1/bin/jbake: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/zrvwr8v0l3vnm4iw5i86fj49b6lf0jg2-jbake-2.6.1
```
