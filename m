From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.5 -> 1.6
Date: Sun, 22 Jul 2018 04:06:28 +0000
Message-ID: <43953.c406839572@nixpkgs.nixlore.dev>
In-Reply-To: <43953@nixpkgs.nixlore.dev>
References: <43953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43953#issuecomment-406839572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43953&attempt_id=87c28655-e38e-42bd-bd19-bef1463403b6)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6/lib  /nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6/bin
patching script interpreter paths in /nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6
/nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ihxxqhpdx3v06la2h02mgqkfvfhhymv3-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6...
/nix/store/wsd3plmwjvpwysv3rc6bsddc3czv3h81-autorandr-1.6
```
