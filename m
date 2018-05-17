From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build with llvm 5.0.2 [18.03]
Date: Thu, 17 May 2018 14:22:12 +0000
Message-ID: <40672.c389884135@nixpkgs.nixlore.dev>
In-Reply-To: <40672@nixpkgs.nixlore.dev>
References: <40672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40672#issuecomment-389884135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40672&attempt_id=f26b96d5-1c1a-43a1-ba87-36551471eade)

Attempted: faust2

Partial log (click to expand)
```
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/share/faust/android/gradlew: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/share/faust/smartKeyboard/android/gradlew: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/faustbench: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/faustpath: interpreter directive changed from " /bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/faust2svg: interpreter directive changed from " /bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/encoderunitypackage: interpreter directive changed from " /bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/sound2reader: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21/bin/faustoptflags: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21...
/nix/store/kcj7lr1lq00s3abcwb1mka6msnxgwj78-faust-2.5.21
```
