From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.8 -> 3.3.9
Date: Fri, 25 May 2018 03:45:02 +0000
Message-ID: <41070.c391932723@nixpkgs.nixlore.dev>
In-Reply-To: <41070@nixpkgs.nixlore.dev>
References: <41070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41070#issuecomment-391932723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41070&attempt_id=a869d8c4-12e6-4ec2-a59a-14b0f00b6e5f)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/bin/arangoexport
shrinking /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/bin/arangodump
shrinking /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/bin/arangobench
gzipping man pages under /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/bin  /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/sbin
patching script interpreter paths in /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9
checking for references to /build in /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9...
moving /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/sbin/* to /nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9/bin
/nix/store/zd4zykm6g61ycqc8arc2v1c4hls3kixw-arangodb-3.3.9
```
