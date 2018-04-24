From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.16 -> 2.0.17
Date: Tue, 24 Apr 2018 20:04:40 +0000
Message-ID: <39430.c384061912@nixpkgs.nixlore.dev>
In-Reply-To: <39430@nixpkgs.nixlore.dev>
References: <39430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39430#issuecomment-384061912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39430&attempt_id=5abb74af-a2fc-425c-be13-2e1d751f7875)

Attempted: kexectools

Partial log (click to expand)
```
shrinking /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/sbin/vmcore-dmesg
shrinking /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/sbin/kdump
shrinking /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/sbin/kexec
gzipping man pages under /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/sbin
patching script interpreter paths in /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17
checking for references to /build in /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17...
moving /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/sbin/* to /nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17/bin
/nix/store/1q0i0jj49z8q87da42s1p93gqmmrps2l-kexec-tools-2.0.17
```
