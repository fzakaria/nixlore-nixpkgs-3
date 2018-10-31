From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libversion: 2.7.0 -> 2.8.1; py-libversion: 1.0.0 -> 1.1.2
Date: Wed, 31 Oct 2018 03:27:45 +0000
Message-ID: <49502.c434548585@nixpkgs.nixlore.dev>
In-Reply-To: <49502@nixpkgs.nixlore.dev>
References: <49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49502#issuecomment-434548585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49502&attempt_id=0cdd11c7-591c-4a17-8a94-71f38ac73119)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1
shrinking /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1/bin/version_compare
shrinking /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1/lib/libversion.so.0.1.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1/lib  /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1/bin
patching script interpreter paths in /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1
checking for references to /build in /nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1...
/nix/store/yzcwcyrq69x2qkh3dxgg00bdfypdj5i0-libversion-2.8.1
```
