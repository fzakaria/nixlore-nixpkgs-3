From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 05:48:25 +0000
Message-ID: <50212.c438545947@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438545947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=803c9853-2d75-4dec-add1-62e24dfef0ee)

Attempted: qemu, talloc

Partial log (click to expand)
```
  CC      s390x-softmmu/hw/s390x/tod-qemu.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
  CC      s390x-softmmu/hw/s390x/s390-ccw.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
  CC      s390x-softmmu/target/s390x/cpu.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
  CC      s390x-softmmu/target/s390x/cpu_models.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/prwbrdrj2j870lavhk8335bz0ijmxfcj-qemu-3.0.0.drv' timed out after 1800 seconds
error: build of '/nix/store/prwbrdrj2j870lavhk8335bz0ijmxfcj-qemu-3.0.0.drv' failed
```
