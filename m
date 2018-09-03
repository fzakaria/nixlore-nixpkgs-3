From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 03 Sep 2018 18:19:17 +0000
Message-ID: <45670.c418172742@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-418172742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=e5e1f9e3-a375-46ef-99bf-ddc749a9f35d)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/spmzs6mabcl0dpj1kg5h7dq39dsif33g-kubernetes-1.11.2-man
checking for references to /build in /nix/store/spmzs6mabcl0dpj1kg5h7dq39dsif33g-kubernetes-1.11.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/8ycmsi4f5al0x8l0cqlpkz03qkgmbifz-kubernetes-1.11.2-pause
shrinking /nix/store/8ycmsi4f5al0x8l0cqlpkz03qkgmbifz-kubernetes-1.11.2-pause/bin/pause
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ycmsi4f5al0x8l0cqlpkz03qkgmbifz-kubernetes-1.11.2-pause/bin
patching script interpreter paths in /nix/store/8ycmsi4f5al0x8l0cqlpkz03qkgmbifz-kubernetes-1.11.2-pause
checking for references to /build in /nix/store/8ycmsi4f5al0x8l0cqlpkz03qkgmbifz-kubernetes-1.11.2-pause...
/nix/store/zax3yglm2x8jnc0a4syxmpjkgc8ddkln-kubernetes-1.11.2
```
