From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hound: 20170324 -> 2018-11-02
Date: Fri, 23 Nov 2018 12:44:50 +0000
Message-ID: <50947.c441232428@nixpkgs.nixlore.dev>
In-Reply-To: <50947@nixpkgs.nixlore.dev>
References: <50947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50947#issuecomment-441232428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50947&attempt_id=046d19c0-582a-4fff-b39c-6a9293763e36)

Attempted: hound

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin
shrinking /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin/bin/houndd
shrinking /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin/bin/hound
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin/bin
patching script interpreter paths in /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin
checking for references to /build in /nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/hr72z2xmc5h3q82hbnyi42qphl215mdb-hound-unstable-2018-11-02-bin
```
