From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocryptfs: 1.1.1 -> 1.5
Date: Fri, 06 Jul 2018 00:19:18 +0000
Message-ID: <43090.c402888258@nixpkgs.nixlore.dev>
In-Reply-To: <43090@nixpkgs.nixlore.dev>
References: <43090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43090#issuecomment-402888258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43090&attempt_id=014469ba-0b9f-421d-b6bf-9d3e05dc0c78)

Attempted: gocryptfs

Partial log (click to expand)
```
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/internal/stupidgcm/benchmark.bash: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/crossbuild.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/test.bash: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/tar-extract.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/write-trace.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/streaming-write.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/streaming-read.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
/nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/build.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -eu"
checking for references to /build in /nix/store/i5qzl32ywrqhkmgff92fi5dnprasygyw-gocryptfs-v1.5...
/nix/store/wfv9rqz34axpm2jxg0sfvlrc29m04lhk-gocryptfs-v1.5-bin
```
