From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.8 -> 1.4.9
Date: Sun, 04 Nov 2018 12:23:00 +0000
Message-ID: <49745.c435665135@nixpkgs.nixlore.dev>
In-Reply-To: <49745@nixpkgs.nixlore.dev>
References: <49745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49745#issuecomment-435665135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49745&attempt_id=3f90638a-5717-4889-949b-39ffb2a25d14)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/04x8adsjlgkg0ck9rzbfbblggahmxf3k-xapian-1.4.9-man
gzipping man pages under /nix/store/04x8adsjlgkg0ck9rzbfbblggahmxf3k-xapian-1.4.9-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/04x8adsjlgkg0ck9rzbfbblggahmxf3k-xapian-1.4.9-man
checking for references to /build in /nix/store/04x8adsjlgkg0ck9rzbfbblggahmxf3k-xapian-1.4.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1dvdi8h6m2g9xw9rb8xvrvifgcr041fr-xapian-1.4.9-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1dvdi8h6m2g9xw9rb8xvrvifgcr041fr-xapian-1.4.9-doc
checking for references to /build in /nix/store/1dvdi8h6m2g9xw9rb8xvrvifgcr041fr-xapian-1.4.9-doc...
/nix/store/r598ck1k96ib7bsa89a60v3dwl4g2wv8-xapian-1.4.9
```
