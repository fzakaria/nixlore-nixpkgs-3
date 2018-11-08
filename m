From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.31 -> 0.1.32
Date: Thu, 08 Nov 2018 09:49:10 +0000
Message-ID: <49897.c436935553@nixpkgs.nixlore.dev>
In-Reply-To: <49897@nixpkgs.nixlore.dev>
References: <49897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49897#issuecomment-436935553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49897&attempt_id=5bf8bb21-04ca-4709-9aa9-dd4600e7e0fa)

Attempted: skopeo

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2dhrahil24gnniv5m9phfz7vykr50rlh-skopeo-0.1.32-bin/bin
patching script interpreter paths in /nix/store/2dhrahil24gnniv5m9phfz7vykr50rlh-skopeo-0.1.32-bin
checking for references to /build in /nix/store/2dhrahil24gnniv5m9phfz7vykr50rlh-skopeo-0.1.32-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/k5kx8ii5al35fp8012k2hy6bgafxhhrk-skopeo-0.1.32-man
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k5kx8ii5al35fp8012k2hy6bgafxhhrk-skopeo-0.1.32-man
checking for references to /build in /nix/store/k5kx8ii5al35fp8012k2hy6bgafxhhrk-skopeo-0.1.32-man...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/2dhrahil24gnniv5m9phfz7vykr50rlh-skopeo-0.1.32-bin
```
