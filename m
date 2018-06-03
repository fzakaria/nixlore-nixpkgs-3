From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] schema2ldif: Init at 1.3
Date: Sun, 03 Jun 2018 20:07:00 +0000
Message-ID: <41424.c394187647@nixpkgs.nixlore.dev>
In-Reply-To: <41424@nixpkgs.nixlore.dev>
References: <41424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41424#issuecomment-394187647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41424&attempt_id=80ba50c4-329e-4d83-b66d-30f8ab037599)

Attempted: schema2ldif

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3
gzipping man pages under /nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3/bin
patching script interpreter paths in /nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3
/nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3/bin/.schema2ldif-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ich2f3n52l6jhdsfhas93zqpkyss9cca-perl-5.24.3/bin/perl"
/nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3/bin/ldap-schema-manager: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ich2f3n52l6jhdsfhas93zqpkyss9cca-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3...
/nix/store/jbwwq96f86dmi2assivzir1w1c0n09cz-schema2ldif-1.3
```
