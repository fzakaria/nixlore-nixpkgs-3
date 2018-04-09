From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Mon, 09 Apr 2018 08:02:02 +0000
Message-ID: <38374.c379668198@nixpkgs.nixlore.dev>
In-Reply-To: <38374@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#issuecomment-379668198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38374&attempt_id=49a357c7-02c8-4481-b6a9-f2e2ecf2e41f)

Attempted: nix-pin

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2/bin
patching script interpreter paths in /nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2
/nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2/bin/nix-pin: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2...
/nix/store/q1win1q16m0c3gncal2g17fpf5hyrrp0-nix-pin-0.1.2
```
