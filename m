From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.39.1 -> 1.39.2
Date: Thu, 10 May 2018 09:25:46 +0000
Message-ID: <40263.c388002435@nixpkgs.nixlore.dev>
In-Reply-To: <40263@nixpkgs.nixlore.dev>
References: <40263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40263#issuecomment-388002435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40263&attempt_id=f9ee2d0c-4841-47ae-8104-d86fa08edc2b)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2
shrinking /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2/lib  /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2/bin
patching script interpreter paths in /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2
/nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2...
/nix/store/n110j363i829z95ww1nkyqfczask2mq6-slic3r-prusa-edition-1.39.2
```
