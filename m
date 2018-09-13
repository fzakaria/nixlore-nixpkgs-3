From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlaser: cleanup and mark linux only
Date: Thu, 13 Sep 2018 19:49:13 +0000
Message-ID: <46622.c421130744@nixpkgs.nixlore.dev>
In-Reply-To: <46622@nixpkgs.nixlore.dev>
References: <46622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46622#issuecomment-421130744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46622&attempt_id=4202345d-437d-4114-8226-765006f6840a)

Attempted: brlaser

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4/$out/lib/cups/filter/rastertobrlaser
-- Installing: /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4/$out/share/cups/drv/brlaser.drv
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4
shrinking /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4/$out/lib/cups/filter/rastertobrlaser
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4
checking for references to /build in /nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4...
/nix/store/1x3ml46xh77k54zkfqc5dh94srhf429a-brlaser-4
```
