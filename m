From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 22:33:33 +0000
Message-ID: <45052.c413360116@nixpkgs.nixlore.dev>
In-Reply-To: <45052@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#issuecomment-413360116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45052&attempt_id=164be9c9-c56c-4376-aa12-906c5801f85a)

Attempted: indicator-application-gtk3

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1
shrinking /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1/libexec/indicator-application/indicator-application-service
shrinking /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1/lib/libapplication.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1/lib  /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1/libexec
patching script interpreter paths in /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1
checking for references to /build in /nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1...
/nix/store/5ryisgplk3rwwzqnsn9fp87pybh8xfr3-indicator-application-gtk3-12.10.1
```
