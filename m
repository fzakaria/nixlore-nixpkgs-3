From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambaMaster: 4.8.0_2018-01-25 -> 2018-03-09
Date: Tue, 13 Mar 2018 12:50:41 +0000
Message-ID: <36874.c372654138@nixpkgs.nixlore.dev>
In-Reply-To: <36874@nixpkgs.nixlore.dev>
References: <36874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36874#issuecomment-372654138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36874&attempt_id=4ae94712-cb80-4a7b-95e1-b470870ce843)

Attempted: sambaMaster

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zr7ar17yb2k0d0d70vqplc632ayfs5sf-samba-unstable-2018-03-09-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr7ar17yb2k0d0d70vqplc632ayfs5sf-samba-unstable-2018-03-09-dev/lib
patching script interpreter paths in /nix/store/zr7ar17yb2k0d0d70vqplc632ayfs5sf-samba-unstable-2018-03-09-dev
checking for references to /build in /nix/store/zr7ar17yb2k0d0d70vqplc632ayfs5sf-samba-unstable-2018-03-09-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7pabd9rn0niksgmhmc5gjqnhyc7n2mms-samba-unstable-2018-03-09-man
gzipping man pages under /nix/store/7pabd9rn0niksgmhmc5gjqnhyc7n2mms-samba-unstable-2018-03-09-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7pabd9rn0niksgmhmc5gjqnhyc7n2mms-samba-unstable-2018-03-09-man
checking for references to /build in /nix/store/7pabd9rn0niksgmhmc5gjqnhyc7n2mms-samba-unstable-2018-03-09-man...
```
