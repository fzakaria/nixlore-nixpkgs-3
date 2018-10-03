From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.10 -> 1.1.11
Date: Wed, 03 Oct 2018 12:39:55 +0000
Message-ID: <47746.c426622406@nixpkgs.nixlore.dev>
In-Reply-To: <47746@nixpkgs.nixlore.dev>
References: <47746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47746#issuecomment-426622406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47746&attempt_id=1553c635-340b-40aa-a9e3-f96f9f1bcb80)

Attempted: packagekit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11/lib  /nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11/libexec  /nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11/bin
patching script interpreter paths in /nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11
/nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8a777v2gj83yc033708ap4f1b6s5kpq1-packagekit-1.1.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/dwdzdqg1jvfi9fvfb61xhgya7c3462rl-packagekit-1.1.11-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwdzdqg1jvfi9fvfb61xhgya7c3462rl-packagekit-1.1.11-dev/lib
patching script interpreter paths in /nix/store/dwdzdqg1jvfi9fvfb61xhgya7c3462rl-packagekit-1.1.11-dev
checking for references to /build in /nix/store/dwdzdqg1jvfi9fvfb61xhgya7c3462rl-packagekit-1.1.11-dev...
```
