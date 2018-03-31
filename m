From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.17 -> 2.0.18
Date: Sat, 31 Mar 2018 15:42:23 +0000
Message-ID: <38180.c377701972@nixpkgs.nixlore.dev>
In-Reply-To: <38180@nixpkgs.nixlore.dev>
References: <38180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38180#issuecomment-377701972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38180&attempt_id=49c481b3-40e7-40a0-90ca-3f8ca395d527)

Attempted: browserpass

Partial log (click to expand)
```
/private/tmp/nix-build-browserpass-2.0.18.drv-0/go /private/tmp/nix-build-browserpass-2.0.18.drv-0
/private/tmp/nix-build-browserpass-2.0.18.drv-0
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nf84ikixd0si234r16klpc8zn6ka5yr-browserpass-2.0.18-bin/lib  /nix/store/4nf84ikixd0si234r16klpc8zn6ka5yr-browserpass-2.0.18-bin/bin
patching script interpreter paths in /nix/store/4nf84ikixd0si234r16klpc8zn6ka5yr-browserpass-2.0.18-bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mpra1a96kjqrv3phn3amnwc9nnyqgwgq-browserpass-2.0.18
/nix/store/mpra1a96kjqrv3phn3amnwc9nnyqgwgq-browserpass-2.0.18/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/4nf84ikixd0si234r16klpc8zn6ka5yr-browserpass-2.0.18-bin
```
