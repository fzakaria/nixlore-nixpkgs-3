From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: 2017-06-30 -> 0.11.0
Date: Mon, 01 Oct 2018 23:07:35 +0000
Message-ID: <47633.c426093311@nixpkgs.nixlore.dev>
In-Reply-To: <47633@nixpkgs.nixlore.dev>
References: <47633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47633#issuecomment-426093311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47633&attempt_id=b8cfc041-4593-46ba-80ab-4336d85502fb)

Attempted: gen-oath-safe

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0/bin
patching script interpreter paths in /nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0
/nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0/bin/.gen-oath-safe-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0...
/nix/store/yf58ii4i9brfk28qri3nv4gi4pskj2p0-gen-oath-safe-0.11.0
```
