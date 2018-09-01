From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Sat, 01 Sep 2018 11:47:14 +0000
Message-ID: <45865.c417854007@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-417854007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45865&attempt_id=85db748d-e214-4b57-a56a-59e6e9ebe111)

Attempted: libvmi

Partial log (click to expand)
```
shrinking /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/bin/vmi-win-guid
shrinking /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/bin/vmi-dump-memory
shrinking /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/bin/vmi-module-list
shrinking /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/bin/vmi-process-list
shrinking /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/lib/libvmi.so.0.0.12
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/lib  /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0/bin
patching script interpreter paths in /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0
checking for references to /build in /nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0...
/nix/store/4ikqxxfzvh2j0lvnakjrl0l64pm9pa0b-libvmi-0.12.0
```
