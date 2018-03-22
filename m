From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update systemd and unbreak staging
Date: Thu, 22 Mar 2018 20:00:25 +0000
Message-ID: <37647.c375438448@nixpkgs.nixlore.dev>
In-Reply-To: <37647@nixpkgs.nixlore.dev>
References: <37647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37647#issuecomment-375438448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37647&attempt_id=4b1dbd29-cec8-4394-bc5d-101db969ea27)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/phakkj9yz35czvj3l5aa02hgj7r79ab1-systemd-238-man/share/man/
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/phakkj9yz35czvj3l5aa02hgj7r79ab1-systemd-238-man
checking for references to /build in /nix/store/phakkj9yz35czvj3l5aa02hgj7r79ab1-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/88qzq81x2bnz9fmmygsj08ympd3fp2wb-systemd-238-dev
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/88qzq81x2bnz9fmmygsj08ympd3fp2wb-systemd-238-dev/lib
patching script interpreter paths in /nix/store/88qzq81x2bnz9fmmygsj08ympd3fp2wb-systemd-238-dev
checking for references to /build in /nix/store/88qzq81x2bnz9fmmygsj08ympd3fp2wb-systemd-238-dev...
/nix/store/00lfkhi73ahybx6pz4ix8s8r54f6k44y-systemd-238
```
