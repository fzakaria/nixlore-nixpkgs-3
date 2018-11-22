From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 17:12:41 +0000
Message-ID: <50835.c441087830@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441087830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=e6fd1271-a6f7-42ff-b56c-907716498f84)

Attempted: go_1_11

Partial log (click to expand)
```
---
Installed Go for linux/arm64 in /build/source
Installed commands in /build/source/bin

The binaries expect /build/source to be copied or moved to /nix/store/vzvrmjxs2i86ichwf3ww39z1aak1hp7w-go-1.11.2/share/go
running tests
./run.bash: line 8: go: command not found
./run.bash: line 48: exec: go: cannot execute: Is a directory
builder for '/nix/store/rzx8q6gzpirzc2h1y43ymyf9b99g7iwv-go-1.11.2.drv' failed with exit code 126
error: build of '/nix/store/rzx8q6gzpirzc2h1y43ymyf9b99g7iwv-go-1.11.2.drv' failed
```
