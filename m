From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Thu, 11 Oct 2018 17:01:23 +0000
Message-ID: <48174.c429036347@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-429036347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=5d865302-20af-4f1e-a6c3-adbbbc1084f0)

Attempted: xorg.libSM

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4m9zn6gk7fs8s7p6p44c1352xllbrjwp-libSM-1.2.3-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4m9zn6gk7fs8s7p6p44c1352xllbrjwp-libSM-1.2.3-dev/lib
patching script interpreter paths in /nix/store/4m9zn6gk7fs8s7p6p44c1352xllbrjwp-libSM-1.2.3-dev
checking for references to /build in /nix/store/4m9zn6gk7fs8s7p6p44c1352xllbrjwp-libSM-1.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7nii4dpzgfj7m2ws53s9yy6iphbg8bjw-libSM-1.2.3-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7nii4dpzgfj7m2ws53s9yy6iphbg8bjw-libSM-1.2.3-doc
checking for references to /build in /nix/store/7nii4dpzgfj7m2ws53s9yy6iphbg8bjw-libSM-1.2.3-doc...
/nix/store/4rpawfipdya4prj4an6nh3l15zniibbc-libSM-1.2.3
```
