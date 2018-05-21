From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Mon, 21 May 2018 10:14:08 +0000
Message-ID: <40470.c390613218@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-390613218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=68cacfe2-338d-430c-adee-1908136e0e1f)

Attempted: libnl

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6g3i8xz29yl74y421wkv36ci87n329sm-libnl-3.4.0/lib
patching script interpreter paths in /nix/store/6g3i8xz29yl74y421wkv36ci87n329sm-libnl-3.4.0
checking for references to /build in /nix/store/6g3i8xz29yl74y421wkv36ci87n329sm-libnl-3.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/rm0hcspvs18qj8qf95q8i7xp09cnr3cp-libnl-3.4.0-man
gzipping man pages under /nix/store/rm0hcspvs18qj8qf95q8i7xp09cnr3cp-libnl-3.4.0-man/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rm0hcspvs18qj8qf95q8i7xp09cnr3cp-libnl-3.4.0-man
checking for references to /build in /nix/store/rm0hcspvs18qj8qf95q8i7xp09cnr3cp-libnl-3.4.0-man...
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
/nix/store/6r6f9840sw1a0yh6r1c7f8bsn70zwsk5-libnl-3.4.0-bin
```
