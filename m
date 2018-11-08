From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Thu, 08 Nov 2018 16:41:03 +0000
Message-ID: <49915.c437067032@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#issuecomment-437067032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49915&attempt_id=1bd6fc4f-e8c1-489e-bd3d-3d616f16be64)

Attempted: rspamd

Partial log (click to expand)
```
shrinking /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/lib/rspamd/librspamd-actrie.so
shrinking /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/bin/rspamadm
shrinking /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/bin/rspamc
shrinking /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/bin/rspamd
gzipping man pages under /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/lib  /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/bin
patching script interpreter paths in /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1
/nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1/bin/rspamd_stats: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/24z497389g4m5g7k0dd9842kwnym4zql-rspamd-1.8.1...
```
