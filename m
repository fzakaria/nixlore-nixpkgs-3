From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Mon, 09 Apr 2018 07:29:31 +0000
Message-ID: <33999.c379660461@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-379660461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33999&attempt_id=ba9fb30e-fc2c-4141-aa93-e96d6cdb5c25)

Attempted: innoextract, unar

Partial log (click to expand)
```
-- Installing: /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6/share/man/man1/innoextract.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6
shrinking /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6/bin/innoextract
gzipping man pages under /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6/bin
patching script interpreter paths in /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6
checking for references to /build in /nix/store/knbsb0b63nnay4za1kbval1qzms3m93p-innoextract-1.6...
[31;1merror:[0m build of '/nix/store/rvzvlz0mjc5p3p35z0lbvrp7cjb3b05l-unar-1.10.1.drv' failed
```
