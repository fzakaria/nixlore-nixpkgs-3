From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stabber: init at 2016-11-09
Date: Thu, 15 Mar 2018 03:48:29 +0000
Message-ID: <36988.c373252043@nixpkgs.nixlore.dev>
In-Reply-To: <36988@nixpkgs.nixlore.dev>
References: <36988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36988#issuecomment-373252043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36988&attempt_id=d79908f5-00da-4c57-935d-45d9d4352e4a)

Attempted: stabber

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
shrinking /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin/stabber
shrinking /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/lib/libstabber.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/lib  /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin
patching script interpreter paths in /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
checking for references to /build in /nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4...
/nix/store/zhk5z3swb4lkc66cchrmbr6mx825pb0r-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
```
