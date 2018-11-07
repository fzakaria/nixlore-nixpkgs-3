From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable Rust doctests on Darwin.
Date: Wed, 07 Nov 2018 12:05:48 +0000
Message-ID: <49839.c436602092@nixpkgs.nixlore.dev>
In-Reply-To: <49839@nixpkgs.nixlore.dev>
References: <49839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49839#issuecomment-436602092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49839&attempt_id=dd408757-a765-4b1f-b53e-ddbaca7bbea5)

Attempted: nix-index

The following builds were skipped because they don't evaluate on aarch64-linux: alacritty

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2
shrinking /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2/bin/nix-index
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2
/nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2...
/nix/store/299bcy5rp0qg8q5iihbbfj7rlahc739l-nix-index-0.1.2
```
