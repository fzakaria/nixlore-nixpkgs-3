From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txt2man: 1.5.6 -> 1.6.0
Date: Thu, 29 Mar 2018 15:03:57 +0000
Message-ID: <38044.c377265083@nixpkgs.nixlore.dev>
In-Reply-To: <38044@nixpkgs.nixlore.dev>
References: <38044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38044#issuecomment-377265083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38044&attempt_id=8fb165fc-1fae-4370-a473-48bd5c28b4ec)

Attempted: txt2man

Partial log (click to expand)
```
cp src2man.1 txt2man.1 bookman.1 /nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/bin
patching script interpreter paths in /nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0
/nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/bin/txt2man: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/bin/src2man: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0/bin/bookman: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/jgfsaw11jbqv9aldizskdx5ajx40myk8-txt2man-1.6.0
```
