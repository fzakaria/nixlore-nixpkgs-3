From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.4.9 -> 3.5.1
Date: Wed, 14 Mar 2018 23:22:37 +0000
Message-ID: <37039.c373207710@nixpkgs.nixlore.dev>
In-Reply-To: <37039@nixpkgs.nixlore.dev>
References: <37039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37039#issuecomment-373207710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37039&attempt_id=3198ddbd-892b-425b-b099-48b24642dbad)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libsass-3.5.1.drv-0/libsass-3.5.1'
make[1]: Leaving directory '/tmp/nix-build-libsass-3.5.1.drv-0/libsass-3.5.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1
shrinking /nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1/lib/libsass.so.1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1/lib 
patching script interpreter paths in /nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1
checking for references to /tmp/nix-build-libsass-3.5.1.drv-0 in /nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1...
/nix/store/k68941z8m2pw5jgmc0f7f2k9x0iv2pcj-libsass-3.5.1
```
