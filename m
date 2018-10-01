From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: 2017-06-30 -> 0.11.0
Date: Mon, 01 Oct 2018 23:07:03 +0000
Message-ID: <47633.c426093203@nixpkgs.nixlore.dev>
In-Reply-To: <47633@nixpkgs.nixlore.dev>
References: <47633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47633#issuecomment-426093203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47633&attempt_id=9dd93b7b-77e3-493c-b919-d84fcbe61327)

Attempted: gen-oath-safe

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0/bin
patching script interpreter paths in /nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0
/nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0/bin/.gen-oath-safe-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0...
/nix/store/5vsjg24ixj00b8y948dmh3c69f9icac7-gen-oath-safe-0.11.0
```
