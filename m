From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 04:06:15 +0000
Message-ID: <38624.c379624496@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379624496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=08a96a29-d54e-423b-8c4a-ba147bd28a6b)

Attempted: antlr, gdb, lldb, pbzx, xcbuild

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxsvbmnr7zd7vbd7h9cm4wzj0z7pa36a-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/fxsvbmnr7zd7vbd7h9cm4wzj0z7pa36a-xcbuild-wrapper-0.1.2-pre
copying path '/nix/store/4rk52w4kpnivna3xx7mygp8ghac28g2i-lldb-5.0.1' from 'https://cache.nixos.org'...
/nix/store/cp4m9h5r7y0npzgsizah0q4p94k5xmix-antlr-2.7.7
/nix/store/42p7z9i09qxk5d94rd6lwm06wd61l2ap-gdb-8.1
/nix/store/4rk52w4kpnivna3xx7mygp8ghac28g2i-lldb-5.0.1
/nix/store/d33rq2isnn060hhvm1d09kyczrvkiydn-pbzx-1.0.2
/nix/store/fxsvbmnr7zd7vbd7h9cm4wzj0z7pa36a-xcbuild-wrapper-0.1.2-pre
```
