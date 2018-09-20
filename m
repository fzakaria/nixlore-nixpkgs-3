From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Thu, 20 Sep 2018 14:01:12 +0000
Message-ID: <46980.c423194571@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423194571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=69d867c2-7724-42b5-92eb-ce58a6676a74)

Attempted: pgtap

Partial log (click to expand)
```
cp sql/pgtap.sql sql/pgtap--0.99.0.sql
cp sql/pgtap-core.sql sql/pgtap-core--0.99.0.sql
cp sql/pgtap-schema.sql sql/pgtap-schema--0.99.0.sql
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qrw8wp8b13bkh54hgrbvwk9w7k1yb2v1-pgtap-0.99.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qrw8wp8b13bkh54hgrbvwk9w7k1yb2v1-pgtap-0.99.0
checking for references to /build in /nix/store/qrw8wp8b13bkh54hgrbvwk9w7k1yb2v1-pgtap-0.99.0...
/nix/store/qrw8wp8b13bkh54hgrbvwk9w7k1yb2v1-pgtap-0.99.0
```
