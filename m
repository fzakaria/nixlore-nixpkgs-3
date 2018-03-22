From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamripper: Enable darwin build
Date: Thu, 22 Mar 2018 20:37:07 +0000
Message-ID: <37644.c375449120@nixpkgs.nixlore.dev>
In-Reply-To: <37644@nixpkgs.nixlore.dev>
References: <37644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37644#issuecomment-375449120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37644&attempt_id=8df9b38c-1326-4566-a959-7a24346cac0b)

Attempted: streamripper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6
shrinking /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6/bin/streamripper
gzipping man pages under /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6/bin
patching script interpreter paths in /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6
checking for references to /build in /nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6...
/nix/store/54yd0w65k228i3z0fd7xxvf2x26vzfys-streamripper-1.64.6
```
