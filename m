From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Mon, 29 Oct 2018 16:01:17 +0000
Message-ID: <49403.c433968156@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-433968156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49403&attempt_id=75e602f4-2bb9-4e3a-add8-86056b483c6c)

Attempted: qemu_test

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ibz4sprmrmvs6r2plwgalsdnslapymvn-qemu-host-cpu-only-for-vm-tests-3.0.0
checking for references to /build in /nix/store/ibz4sprmrmvs6r2plwgalsdnslapymvn-qemu-host-cpu-only-for-vm-tests-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/ibz4sprmrmvs6r2plwgalsdnslapymvn-qemu-host-cpu-only-for-vm-tests-3.0.0
```
