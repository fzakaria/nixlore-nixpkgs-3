From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.4 -> 0.7.5
Date: Mon, 30 Apr 2018 21:54:07 +0000
Message-ID: <39759.c385540395@nixpkgs.nixlore.dev>
In-Reply-To: <39759@nixpkgs.nixlore.dev>
References: <39759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39759#issuecomment-385540395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39759&attempt_id=f32911ba-0677-44dc-bf69-5fcae52c6c7f)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5
gzipping man pages under /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5/bin
patching script interpreter paths in /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5
/nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5...
/nix/store/w1dx6w49p57smkgizia3qgd0314j2z3w-mwic-0.7.5
```
