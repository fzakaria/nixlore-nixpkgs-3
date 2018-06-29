From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Fri, 29 Jun 2018 00:36:01 +0000
Message-ID: <42747.c401213356@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401213356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=c0f1a149-2965-4d32-a22c-e9e9dcccb3f8)

Attempted: llvm_6, clang_6

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qdpjmfi368hpwk4l5iyil5hqfqb3941f-clang-wrapper-6.0.1
patching script interpreter paths in /nix/store/qdpjmfi368hpwk4l5iyil5hqfqb3941f-clang-wrapper-6.0.1
checking for references to /build in /nix/store/qdpjmfi368hpwk4l5iyil5hqfqb3941f-clang-wrapper-6.0.1...
/nix/store/rij41z16vyh00lnhh5f4lvnc36l3788f-llvm-6.0.1
/nix/store/qdpjmfi368hpwk4l5iyil5hqfqb3941f-clang-wrapper-6.0.1
```
