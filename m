From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 14:17:20 +0000
Message-ID: <36377.c370794992@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370794992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=f1ebb628-862a-4c8f-be43-2e6599b89f48)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-SDL-1.2.15.drv-0 in /nix/store/nkllcd13imbp2xrxabg7i36g6027d5qi-SDL-1.2.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev
gzipping man pages under /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev/lib  /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev/bin 
patching script interpreter paths in /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev
/nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev/bin/sdl-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-SDL-1.2.15.drv-0 in /nix/store/n4bfayb6nr8fbpsandv66azyzld55517-SDL-1.2.15-dev...
/nix/store/nkllcd13imbp2xrxabg7i36g6027d5qi-SDL-1.2.15
/nix/store/rxj502vqrm296b1in6n306cnmr2sg0mz-SDL2-2.0.7
```
