From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppEigen: fix Darwin build
Date: Wed, 20 Jun 2018 17:47:08 +0000
Message-ID: <42289.c398838111@nixpkgs.nixlore.dev>
In-Reply-To: <42289@nixpkgs.nixlore.dev>
References: <42289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42289#issuecomment-398838111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42289&attempt_id=1b95f311-7332-478a-8299-fa792f3569dc)

Attempted: rPackages.RcppEigen

Partial log (click to expand)
```
** installing vignettes
** testing if installed package can be loaded
* DONE (RcppEigen)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h94sch7rvprv0whj682ivb7asmx5jwf2-r-RcppEigen-0.3.3.4.0
shrinking /nix/store/h94sch7rvprv0whj682ivb7asmx5jwf2-r-RcppEigen-0.3.3.4.0/library/RcppEigen/libs/RcppEigen.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h94sch7rvprv0whj682ivb7asmx5jwf2-r-RcppEigen-0.3.3.4.0
checking for references to /build in /nix/store/h94sch7rvprv0whj682ivb7asmx5jwf2-r-RcppEigen-0.3.3.4.0...
/nix/store/h94sch7rvprv0whj682ivb7asmx5jwf2-r-RcppEigen-0.3.3.4.0
```
