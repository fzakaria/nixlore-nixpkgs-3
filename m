From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.2 -> 1.5.3
Date: Mon, 19 Nov 2018 04:12:19 +0000
Message-ID: <50666.c439766437@nixpkgs.nixlore.dev>
In-Reply-To: <50666@nixpkgs.nixlore.dev>
References: <50666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50666#issuecomment-439766437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50666&attempt_id=59ff5f4e-c429-4137-b749-4277b8b6d016)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zid87b2ngcwad2jkx34llw9hznx5mz5-epoxy-1.5.3/lib
patching script interpreter paths in /nix/store/3zid87b2ngcwad2jkx34llw9hznx5mz5-epoxy-1.5.3
checking for references to /build in /nix/store/3zid87b2ngcwad2jkx34llw9hznx5mz5-epoxy-1.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/jhnsp7ryw76vzxnpn8qwbzm0zpfnznfh-epoxy-1.5.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhnsp7ryw76vzxnpn8qwbzm0zpfnznfh-epoxy-1.5.3-dev/lib
patching script interpreter paths in /nix/store/jhnsp7ryw76vzxnpn8qwbzm0zpfnznfh-epoxy-1.5.3-dev
checking for references to /build in /nix/store/jhnsp7ryw76vzxnpn8qwbzm0zpfnznfh-epoxy-1.5.3-dev...
/nix/store/3zid87b2ngcwad2jkx34llw9hznx5mz5-epoxy-1.5.3
```
