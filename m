From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: 1.3.0 -> 1.3.1
Date: Thu, 08 Mar 2018 19:59:58 +0000
Message-ID: <36510.c371606105@nixpkgs.nixlore.dev>
In-Reply-To: <36510@nixpkgs.nixlore.dev>
References: <36510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36510#issuecomment-371606105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36510&attempt_id=b28f87aa-2264-42a1-ac40-a9867dccd804)

Partial log (click to expand)
```
/nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1
shrinking /nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1/bin/.tamarin-prover-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1/bin 
patching script interpreter paths in /nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1
checking for references to /tmp/nix-build-tamarin-prover-1.3.1.drv-0 in /nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1...
/nix/store/al864jh05vxnvixbfnljvaa1cw96r7kn-tamarin-prover-1.3.1
```
