From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.6 -> 1.7
Date: Tue, 27 Feb 2018 21:43:15 +0000
Message-ID: <35903.c369036683@nixpkgs.nixlore.dev>
In-Reply-To: <35903@nixpkgs.nixlore.dev>
References: <35903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35903#issuecomment-369036683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35903&attempt_id=ff2e1ece-9279-494f-a628-afc962ac20a0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7
shrinking /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7/bin/nnn
gzipping man pages under /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7/bin 
patching script interpreter paths in /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7
/nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7/bin/nlay: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-nnn-1.7.drv-0 in /nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7...
/nix/store/ngfp53p6v3x8mxl3a5a7n4qjs3x13bdv-nnn-1.7
```
