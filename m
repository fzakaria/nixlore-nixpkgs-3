From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Sat, 12 May 2018 12:59:11 +0000
Message-ID: <40081.c388553607@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-388553607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=1bd96cc5-963d-4075-8451-6b90957909e7)

Attempted: mkvtoolnix-cli

Partial log (click to expand)
```
         CXX src/common/wavpack.cpp
         CXX src/common/vobsub.cpp
         CXX src/common/vint.cpp
         CXX src/common/version.cpp
g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
builder for '/nix/store/9mivv5c22rl0vqmsb3b0jgr2zvwaaivd-mkvtoolnix-23.0.0.drv' failed with exit code 4
[31;1merror:[0m build of '/nix/store/9mivv5c22rl0vqmsb3b0jgr2zvwaaivd-mkvtoolnix-23.0.0.drv' failed
```
