From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: Fix regression due to missing X libs
Date: Wed, 13 Jun 2018 11:21:38 +0000
Message-ID: <41890.c396903392@nixpkgs.nixlore.dev>
In-Reply-To: <41890@nixpkgs.nixlore.dev>
References: <41890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41890#issuecomment-396903392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41890&attempt_id=9ee0dd56-5d93-4a9c-8634-a7ac065d9427)

Attempted: ngspice

Partial log (click to expand)
```
shrinking /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib/ngspice/table.cm
shrinking /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib/ngspice/xtraevt.cm
shrinking /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib/ngspice/spice2poly.cm
shrinking /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib/ngspice/xtradev.cm
gzipping man pages under /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/lib  /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28/bin
patching script interpreter paths in /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28
checking for references to /build in /nix/store/yllr15hmq4w21zpwxixsc99lhp8zkcw4-ngspice-28...
```
