From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBDPg: disable tests
Date: Thu, 31 May 2018 09:50:19 +0000
Message-ID: <41305.c393477935@nixpkgs.nixlore.dev>
In-Reply-To: <41305@nixpkgs.nixlore.dev>
References: <41305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41305#issuecomment-393477935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41305&attempt_id=6cfc2b04-f14d-41fd-a3ad-8c766fc96289)

Attempted: perlPackages.DBDPg

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q97h57vkyb6ixl9snk1bfdfmgk60b0h2-perl-DBD-Pg-3.5.3/lib
patching script interpreter paths in /nix/store/q97h57vkyb6ixl9snk1bfdfmgk60b0h2-perl-DBD-Pg-3.5.3
checking for references to /build in /nix/store/q97h57vkyb6ixl9snk1bfdfmgk60b0h2-perl-DBD-Pg-3.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/qawchi80jy305sihgd5g0dxb6dhfi1p9-perl-DBD-Pg-3.5.3-devdoc
gzipping man pages under /nix/store/qawchi80jy305sihgd5g0dxb6dhfi1p9-perl-DBD-Pg-3.5.3-devdoc/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qawchi80jy305sihgd5g0dxb6dhfi1p9-perl-DBD-Pg-3.5.3-devdoc
checking for references to /build in /nix/store/qawchi80jy305sihgd5g0dxb6dhfi1p9-perl-DBD-Pg-3.5.3-devdoc...
/nix/store/q97h57vkyb6ixl9snk1bfdfmgk60b0h2-perl-DBD-Pg-3.5.3
```
