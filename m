From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] schema2ldif: Init at 1.3
Date: Sun, 03 Jun 2018 20:03:02 +0000
Message-ID: <41424.c394187410@nixpkgs.nixlore.dev>
In-Reply-To: <41424@nixpkgs.nixlore.dev>
References: <41424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41424#issuecomment-394187410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41424&attempt_id=697f3d95-dca8-4448-8584-e3fecef3b0fd)

Attempted: schema2ldif

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3
gzipping man pages under /nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3/bin
patching script interpreter paths in /nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3
/nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3/bin/ldap-schema-manager: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
/nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3/bin/.schema2ldif-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qrsbpchqw6xkfjk74cvg7p3h0pz3agzy-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3...
/nix/store/r9qbagri6v05qgx8hmprs2my3q7239rb-schema2ldif-1.3
```
