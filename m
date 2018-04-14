From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sat, 14 Apr 2018 12:19:21 +0000
Message-ID: <38930.c381325256@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381325256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=c1f66dfa-0684-4fda-9095-984f5f7a0349)

Attempted: qemu_test_gtk

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1as7i1l9jjrhqp95f0bklysqfnr8q5d-qemu-host-cpu-only-for-vm-tests-2.11.1/libexec  /nix/store/n1as7i1l9jjrhqp95f0bklysqfnr8q5d-qemu-host-cpu-only-for-vm-tests-2.11.1/bin
patching script interpreter paths in /nix/store/n1as7i1l9jjrhqp95f0bklysqfnr8q5d-qemu-host-cpu-only-for-vm-tests-2.11.1
checking for references to /build in /nix/store/n1as7i1l9jjrhqp95f0bklysqfnr8q5d-qemu-host-cpu-only-for-vm-tests-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/n1as7i1l9jjrhqp95f0bklysqfnr8q5d-qemu-host-cpu-only-for-vm-tests-2.11.1
```
