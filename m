From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBDPg: disable tests
Date: Thu, 31 May 2018 09:49:58 +0000
Message-ID: <41305.c393477835@nixpkgs.nixlore.dev>
In-Reply-To: <41305@nixpkgs.nixlore.dev>
References: <41305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41305#issuecomment-393477835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41305&attempt_id=8106b3b4-123f-4ae7-b635-f6046dfe22b9)

Attempted: perlPackages.DBDPg

The following builds were skipped because they don't evaluate on x86_64-darwin: hydra

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/iabjrpjahxc9mcpms6cbd1yvmr037kq9-perl-DBD-Pg-3.5.3/share/man/man3 to /nix/store/6wyms3ds1cxmnrzwprfpg8ql20pgcs6n-perl-DBD-Pg-3.5.3-devdoc/share/man/man3
Removing empty /nix/store/iabjrpjahxc9mcpms6cbd1yvmr037kq9-perl-DBD-Pg-3.5.3/share/man/ and (possibly) its parents
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iabjrpjahxc9mcpms6cbd1yvmr037kq9-perl-DBD-Pg-3.5.3/lib
patching script interpreter paths in /nix/store/iabjrpjahxc9mcpms6cbd1yvmr037kq9-perl-DBD-Pg-3.5.3
gzipping man pages under /nix/store/6wyms3ds1cxmnrzwprfpg8ql20pgcs6n-perl-DBD-Pg-3.5.3-devdoc/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6wyms3ds1cxmnrzwprfpg8ql20pgcs6n-perl-DBD-Pg-3.5.3-devdoc
/nix/store/iabjrpjahxc9mcpms6cbd1yvmr037kq9-perl-DBD-Pg-3.5.3
```
