From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add more deepin packages
Date: Sat, 08 Sep 2018 16:14:33 +0000
Message-ID: <46373.c419654625@nixpkgs.nixlore.dev>
In-Reply-To: <46373@nixpkgs.nixlore.dev>
References: <46373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46373#issuecomment-419654625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46373&attempt_id=5530d8f0-7565-409b-b06c-b77233bc8793)

Attempted: deepin.deepin-sound-theme, deepin.go-gir-generator, deepin.go-lib, deepin.go-dbus-generator, deepin.go-dbus-factory, deepin.dbus-factory

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wgn3574s4kfpd4mhqs96csrinf2f1jy-go-gir-generator-1.0.4/bin
patching script interpreter paths in /nix/store/8wgn3574s4kfpd4mhqs96csrinf2f1jy-go-gir-generator-1.0.4
checking for references to /build in /nix/store/8wgn3574s4kfpd4mhqs96csrinf2f1jy-go-gir-generator-1.0.4...
/nix/store/ln43p50ms4jr8dg7ymh8q35xvdk1bmmm-deepin-sound-theme-15.10.3
/nix/store/8wgn3574s4kfpd4mhqs96csrinf2f1jy-go-gir-generator-1.0.4
/nix/store/kx0cx6rix6ad6hl2grgn9gwqrczxakiv-go-lib-1.2.16.1
/nix/store/f6lpq1sic9idgsg2r9f742wiaskikmcl-go-dbus-generator-0.6.6
/nix/store/32ajd033ih0qmj58cgqdgaa5glkvpg58-go-dbus-factory-0.0.7.1
/nix/store/z0lgvl3dwgacvjhcrdd2cpp4bw3vcg1v-dbus-factory-3.1.17
```
