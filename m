From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.18 -> 2.14.21
Date: Thu, 20 Sep 2018 20:55:03 +0000
Message-ID: <47053.c423329929@nixpkgs.nixlore.dev>
In-Reply-To: <47053@nixpkgs.nixlore.dev>
References: <47053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47053#issuecomment-423329929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47053&attempt_id=9fe65c70-f6c8-404a-b8d1-5660809f80cd)

Attempted: flexget

Partial log (click to expand)
```
/build/FlexGet-2.14.21
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21/lib  /nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21/bin
patching script interpreter paths in /nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21
checking for references to /build in /nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21...
wrapping `/nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21/bin/flexget'...
wrapping `/nix/store/ccg1w92zqwpdh80d9miyrffm5xdm03mv-FlexGet-2.14.21/bin/flexget-headless'...
```
