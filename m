From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.20.0 -> 1.20.2
Date: Fri, 17 Aug 2018 07:48:40 +0000
Message-ID: <45206.c413786646@nixpkgs.nixlore.dev>
In-Reply-To: <45206@nixpkgs.nixlore.dev>
References: <45206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45206#issuecomment-413786646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45206&attempt_id=a71ec4df-5a2c-42fc-bc26-a955d3d2ba70)

Attempted: libqmi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g6zfxkbfip32h3bz9gl7dnx464l68s2v-libqmi-1.20.2-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6zfxkbfip32h3bz9gl7dnx464l68s2v-libqmi-1.20.2-dev/lib
patching script interpreter paths in /nix/store/g6zfxkbfip32h3bz9gl7dnx464l68s2v-libqmi-1.20.2-dev
checking for references to /build in /nix/store/g6zfxkbfip32h3bz9gl7dnx464l68s2v-libqmi-1.20.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/30a8qyd25bflpyps36i0s9466w7h4b3a-libqmi-1.20.2-devdoc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/30a8qyd25bflpyps36i0s9466w7h4b3a-libqmi-1.20.2-devdoc
checking for references to /build in /nix/store/30a8qyd25bflpyps36i0s9466w7h4b3a-libqmi-1.20.2-devdoc...
/nix/store/msra236l60n5ac3vw75bxzsva68nbj1a-libqmi-1.20.2
```
