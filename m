From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.30.2 -> 0.31.0
Date: Tue, 25 Sep 2018 14:03:56 +0000
Message-ID: <47319.c424356312@nixpkgs.nixlore.dev>
In-Reply-To: <47319@nixpkgs.nixlore.dev>
References: <47319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47319#issuecomment-424356312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47319&attempt_id=f2186384-06a1-48f8-a4e2-b8ee52ae7bcb)

Attempted: cadvisor

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0
shrinking /nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0/bin/cadvisor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0/bin
patching script interpreter paths in /nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0
checking for references to /build in /nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0...
/nix/store/96spy27yg7r0wvzgfplrjpc5iq1158c2-cadvisor-0.31.0
```
