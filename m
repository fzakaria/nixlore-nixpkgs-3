From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.0.1.3 -> 4.0.1.4
Date: Sat, 31 Mar 2018 00:14:24 +0000
Message-ID: <38158.c377650422@nixpkgs.nixlore.dev>
In-Reply-To: <38158@nixpkgs.nixlore.dev>
References: <38158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38158#issuecomment-377650422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38158&attempt_id=f0de1c05-6168-49f2-ba60-c718d371ce06)

Attempted: rocksndiamonds

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rocksndiamonds-4.0.1.4/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4
shrinking /nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4/bin/rocksndiamonds
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4/bin
patching script interpreter paths in /nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4
checking for references to /build in /nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4...
/nix/store/qc6pz1shky469plf4xrhv8nf6a6j5fcp-rocksndiamonds-4.0.1.4
```
