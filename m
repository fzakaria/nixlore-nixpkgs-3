From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyfiglet: 0.7.5 -> 0.7.6
Date: Fri, 09 Nov 2018 05:40:27 +0000
Message-ID: <49985.c437256355@nixpkgs.nixlore.dev>
In-Reply-To: <49985@nixpkgs.nixlore.dev>
References: <49985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49985#issuecomment-437256355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49985&attempt_id=e9b4a8d4-b8aa-47cc-a3b9-8d05556e516f)

Attempted: python36Packages.pyfiglet

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pyfiglet-0.7.6
/build/pyfiglet-0.7.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6/lib  /nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6/bin
patching script interpreter paths in /nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6
checking for references to /build in /nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6...
wrapping `/nix/store/l7yxy5yzv52fisrdmsa4kifawrnqr5v7-python3.6-pyfiglet-0.7.6/bin/pyfiglet'...
```
