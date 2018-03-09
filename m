From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11 -> 0.11.1
Date: Fri, 09 Mar 2018 23:28:24 +0000
Message-ID: <36707.c371974513@nixpkgs.nixlore.dev>
In-Reply-To: <36707@nixpkgs.nixlore.dev>
References: <36707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36707#issuecomment-371974513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36707&attempt_id=b5909b7d-89e8-4e17-9640-a469d2df1168)

Partial log (click to expand)
```
shrinking /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/lib/libumockdev-preload.so.0.0.0
shrinking /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/lib/libumockdev.so.0.3.0
shrinking /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/bin/umockdev-run
shrinking /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/bin/umockdev-record
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/lib  /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/bin
patching script interpreter paths in /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1
/nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1...
/nix/store/c3y3128d42kfxnz0qz2ji1im0czssdvh-umockdev-0.11.1
```
