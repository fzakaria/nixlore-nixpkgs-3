From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stabber: init at 2016-11-09
Date: Thu, 15 Mar 2018 03:46:01 +0000
Message-ID: <36988.c373251714@nixpkgs.nixlore.dev>
In-Reply-To: <36988@nixpkgs.nixlore.dev>
References: <36988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36988#issuecomment-373251714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36988&attempt_id=ecd843e6-e934-4f3c-8c3b-e63fa799eabc)

Attempted: stabber

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
shrinking /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin/stabber
shrinking /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/lib/libstabber.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/lib  /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin 
patching script interpreter paths in /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
checking for references to /tmp/nix-build-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4.drv-0 in /nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4...
/nix/store/czasiwclw4y5jfdvwcshxlmsvgiba8bj-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
```
