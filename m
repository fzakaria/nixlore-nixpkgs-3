From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.365 -> 0.10.420
Date: Fri, 09 Nov 2018 23:12:53 +0000
Message-ID: <50077.c437524696@nixpkgs.nixlore.dev>
In-Reply-To: <50077@nixpkgs.nixlore.dev>
References: <50077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50077#issuecomment-437524696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50077&attempt_id=a5f05bd1-dd29-46b7-96de-fb0987156d01)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420/bin
patching script interpreter paths in /nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420
/nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420/share/jackett-0.10.420/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420...
/nix/store/8p404g3939pblqmm5mnhhz9jnhkhp3b0-jackett-0.10.420
```
