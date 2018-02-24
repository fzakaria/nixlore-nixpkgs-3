From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: patch broken go version check
Date: Sat, 24 Feb 2018 01:45:05 +0000
Message-ID: <35425.c368186702@nixpkgs.nixlore.dev>
In-Reply-To: <35425@nixpkgs.nixlore.dev>
References: <35425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35425#issuecomment-368186702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35425&attempt_id=f42aa6c1-0131-481f-a3ff-241640515ce9)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/pjlsynjd21wjblr8dc1vy788qvfp612n-kubernetes-1.9.1-man
checking for references to /build in /nix/store/pjlsynjd21wjblr8dc1vy788qvfp612n-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/yhmlckhzkr8jwdhmmj2valkp5w4izlp3-kubernetes-1.9.1-pause
shrinking /nix/store/yhmlckhzkr8jwdhmmj2valkp5w4izlp3-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhmlckhzkr8jwdhmmj2valkp5w4izlp3-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/yhmlckhzkr8jwdhmmj2valkp5w4izlp3-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/yhmlckhzkr8jwdhmmj2valkp5w4izlp3-kubernetes-1.9.1-pause...
/nix/store/cfqll0g3gsyrwc12hjj9cxry4v8qdb3m-kubernetes-1.9.1
```
