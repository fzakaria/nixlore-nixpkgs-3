From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: init at 3.4.6
Date: Sun, 20 May 2018 01:33:44 +0000
Message-ID: <40742.c390451167@nixpkgs.nixlore.dev>
In-Reply-To: <40742@nixpkgs.nixlore.dev>
References: <40742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40742#issuecomment-390451167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40742&attempt_id=99a27733-ae66-4768-83e3-860b4d3c773a)

Attempted: antibody

Partial log (click to expand)
```
/private/tmp/nix-build-antibody-3.4.6.drv-0/go /private/tmp/nix-build-antibody-3.4.6.drv-0
/private/tmp/nix-build-antibody-3.4.6.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1lcl6dgrla6kfnbgfm16ji4f9l9p26x-antibody-3.4.6-bin/bin
patching script interpreter paths in /nix/store/r1lcl6dgrla6kfnbgfm16ji4f9l9p26x-antibody-3.4.6-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/idlk1n4qqpwbb1s129n7jqibmc8bl4q0-antibody-3.4.6
/nix/store/idlk1n4qqpwbb1s129n7jqibmc8bl4q0-antibody-3.4.6/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/r1lcl6dgrla6kfnbgfm16ji4f9l9p26x-antibody-3.4.6-bin
```
