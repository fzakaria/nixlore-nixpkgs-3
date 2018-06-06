From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.28 -> 2.00
Date: Wed, 06 Jun 2018 12:15:11 +0000
Message-ID: <41570.c395047484@nixpkgs.nixlore.dev>
In-Reply-To: <41570@nixpkgs.nixlore.dev>
References: <41570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41570#issuecomment-395047484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41570&attempt_id=204c2878-b3c6-4b5a-b285-2b3871b345f2)

Attempted: cryptoverif

Partial log (click to expand)
```
Use String.uppercase_ascii instead.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00
shrinking /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00/bin/cryptoverif
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00/libexec  /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00/bin
patching script interpreter paths in /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00
checking for references to /build in /nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00...
/nix/store/449i03imd329g3yi4gbmcbq9pv5ijpib-cryptoverif-2.00
```
