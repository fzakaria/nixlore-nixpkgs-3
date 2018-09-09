From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: Fix build
Date: Sun, 09 Sep 2018 19:54:05 +0000
Message-ID: <46442.c419740554@nixpkgs.nixlore.dev>
In-Reply-To: <46442@nixpkgs.nixlore.dev>
References: <46442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46442#issuecomment-419740554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46442&attempt_id=4fd600c2-2548-492d-9875-96930b8e1841)

Attempted: castxml

Partial log (click to expand)
```
-- Installing: /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/man/man1/castxml.1
post-installation fixup
moving /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/man to /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403
shrinking /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/bin/castxml
gzipping man pages under /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403/bin
patching script interpreter paths in /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403
checking for references to /build in /nix/store/b6l7sncv5cnj5ms4q9xdb1yky55r8ap5-CastXML-20180403...
```
