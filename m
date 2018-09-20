From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Thu, 20 Sep 2018 14:01:26 +0000
Message-ID: <46980.c423194647@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423194647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=2a7a9803-488d-45c6-a13c-205d413fe479)

Attempted: pgtap

Partial log (click to expand)
```
cp sql/pgtap.sql sql/pgtap--0.99.0.sql
cp sql/pgtap-core.sql sql/pgtap-core--0.99.0.sql
cp sql/pgtap-schema.sql sql/pgtap-schema--0.99.0.sql
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3n3cf4i3pkfjgzwwlk6bc1h2b0hczf7r-pgtap-0.99.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3n3cf4i3pkfjgzwwlk6bc1h2b0hczf7r-pgtap-0.99.0
checking for references to /build in /nix/store/3n3cf4i3pkfjgzwwlk6bc1h2b0hczf7r-pgtap-0.99.0...
/nix/store/3n3cf4i3pkfjgzwwlk6bc1h2b0hczf7r-pgtap-0.99.0
```
