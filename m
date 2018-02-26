From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 3.9 -> 4.0
Date: Mon, 26 Feb 2018 08:28:22 +0000
Message-ID: <35631.c368424423@nixpkgs.nixlore.dev>
In-Reply-To: <35631@nixpkgs.nixlore.dev>
References: <35631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35631#issuecomment-368424423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35631&attempt_id=30f96e4c-e906-4956-b7c0-53e5ea383617)

Partial log (click to expand)
```
install -m 644 entr.1 /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0
shrinking /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0/bin/entr
gzipping man pages under /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0/bin 
patching script interpreter paths in /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0
checking for references to /tmp/nix-build-entr-4.0.drv-0 in /nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0...
/nix/store/c0571y53r1krsbg57vn8pwg9sfm7wcxq-entr-4.0
```
