From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Thu, 12 Jul 2018 21:51:12 +0000
Message-ID: <43438.c404662195@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404662195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=a3c8f769-2823-4762-abb9-f7d842ad7319)

Attempted: xscope

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-xscope-1.4.1.drv-0/xscope-1.4.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1
shrinking /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1/bin/xscope
gzipping man pages under /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1/bin 
patching script interpreter paths in /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1
checking for references to /tmp/nix-build-xscope-1.4.1.drv-0 in /nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1...
/nix/store/s7bb3wy8fhvs44q5skzyxgzw1qvi54z4-xscope-1.4.1
```
