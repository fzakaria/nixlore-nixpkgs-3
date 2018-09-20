From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSCP & perlPackages.NetSSH: init at 0.08 & 0.09
Date: Thu, 20 Sep 2018 15:06:14 +0000
Message-ID: <46896.c423218548@nixpkgs.nixlore.dev>
In-Reply-To: <46896@nixpkgs.nixlore.dev>
References: <46896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46896#issuecomment-423218548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46896&attempt_id=cf4faaea-6284-4f3a-880b-cb93ba0abdad)

Attempted: perlPackages.NetSCP, perlPackages.NetSSH

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w4h5gybsssfqbdpydbswl05gzxp4s73d-perl5.28.0-Net-SCP-0.08.reprise/lib
patching script interpreter paths in /nix/store/w4h5gybsssfqbdpydbswl05gzxp4s73d-perl5.28.0-Net-SCP-0.08.reprise
checking for references to /build in /nix/store/w4h5gybsssfqbdpydbswl05gzxp4s73d-perl5.28.0-Net-SCP-0.08.reprise...
shrinking RPATHs of ELF executables and libraries in /nix/store/57p8jp1p1dgis0qi5rfhxc354jwnmbyi-perl5.28.0-Net-SCP-0.08.reprise-devdoc
gzipping man pages under /nix/store/57p8jp1p1dgis0qi5rfhxc354jwnmbyi-perl5.28.0-Net-SCP-0.08.reprise-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/57p8jp1p1dgis0qi5rfhxc354jwnmbyi-perl5.28.0-Net-SCP-0.08.reprise-devdoc
checking for references to /build in /nix/store/57p8jp1p1dgis0qi5rfhxc354jwnmbyi-perl5.28.0-Net-SCP-0.08.reprise-devdoc...
/nix/store/w4h5gybsssfqbdpydbswl05gzxp4s73d-perl5.28.0-Net-SCP-0.08.reprise
/nix/store/9l7djjv56fm33l56c8m8sa8ak1mi8sb5-perl5.28.0-Net-SSH-0.09
```
