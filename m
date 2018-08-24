From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libkeepass: init at 0.3.0
Date: Fri, 24 Aug 2018 08:08:58 +0000
Message-ID: <45528.c415685811@nixpkgs.nixlore.dev>
In-Reply-To: <45528@nixpkgs.nixlore.dev>
References: <45528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45528#issuecomment-415685811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45528&attempt_id=2d93001b-e8f3-4836-8499-ace58a9f1b86)

Attempted: python2.pkgs.libkeepass, python3.pkgs.libkeepass

Partial log (click to expand)
```
Requirement already satisfied: lxml>=3.2.1 in /nix/store/gm7mi7piqwx8gp8npdna5ksxcvl74hbv-python3.6-lxml-4.2.3/lib/python3.6/site-packages (from libkeepass==0.3.0) (4.2.3)
Installing collected packages: libkeepass
Successfully installed libkeepass-0.3.0
/private/tmp/nix-build-python3.6-libkeepass-0.3.0.drv-0/libkeepass-0.3.0
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/74dw5vfk5lrmh04agpy1xfjy0ag6xmmh-python3.6-libkeepass-0.3.0/lib
patching script interpreter paths in /nix/store/74dw5vfk5lrmh04agpy1xfjy0ag6xmmh-python3.6-libkeepass-0.3.0
/nix/store/6szaq3p3b7mdsq3ssf0hqvx4747k0ava-python2.7-libkeepass-0.3.0
/nix/store/74dw5vfk5lrmh04agpy1xfjy0ag6xmmh-python3.6-libkeepass-0.3.0
```
