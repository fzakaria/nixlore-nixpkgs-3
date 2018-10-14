From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoke: 1.1.1 -> 1.2.0
Date: Sun, 14 Oct 2018 15:34:56 +0000
Message-ID: <48408.c429636169@nixpkgs.nixlore.dev>
In-Reply-To: <48408@nixpkgs.nixlore.dev>
References: <48408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48408#issuecomment-429636169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48408&attempt_id=64b98b54-7255-4d18-b468-1761cf4e7c4f)

Attempted: python27Packages.invoke, python36Packages.invoke, pipenv

Partial log (click to expand)
```
Successfully installed pipenv-2018.10.9
/build/pipenv-2018.10.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9/lib  /nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9/bin
patching script interpreter paths in /nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9
checking for references to /build in /nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9...
wrapping `/nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9/bin/pipenv-resolver'...
wrapping `/nix/store/kc88wvh084ky0wbc2zzj4xj0ac8s5i74-pipenv-2018.10.9/bin/pipenv'...
```
