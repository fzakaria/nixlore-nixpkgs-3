From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaosd: init at 0.2.7-9-g177589f
Date: Sun, 21 Oct 2018 19:57:17 +0000
Message-ID: <48338.c431698900@nixpkgs.nixlore.dev>
In-Reply-To: <48338@nixpkgs.nixlore.dev>
References: <48338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48338#issuecomment-431698900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48338&attempt_id=1c045ff1-dfcd-461a-b407-98806cb7d043)

Attempted: libaosd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f
shrinking /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/bin/aosd_cat
shrinking /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/lib/libaosd-text.so.2.0.0
shrinking /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/lib/libaosd.so.2.0.0
gzipping man pages under /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/lib  /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f/bin
patching script interpreter paths in /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f
checking for references to /build in /nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f...
/nix/store/4ybjwp9k8pagjq429dipv8qdsvbmi2w0-libaosd-0.2.7-9-g177589f
```
