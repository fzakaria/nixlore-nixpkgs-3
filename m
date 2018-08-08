From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.18 -> 5.19.1
Date: Wed, 08 Aug 2018 04:45:48 +0000
Message-ID: <44668.c411283741@nixpkgs.nixlore.dev>
In-Reply-To: <44668@nixpkgs.nixlore.dev>
References: <44668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44668#issuecomment-411283741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44668&attempt_id=44d393ff-cdd2-4458-bab7-7ad63c8287cb)

Attempted: wcslib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1
shrinking /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1/bin/fitshdr
shrinking /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1/lib/libwcs.so.5.19.1
gzipping man pages under /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1/lib  /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1/bin
patching script interpreter paths in /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1
checking for references to /build in /nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1...
/nix/store/xvxfcgj4wykvhhagrl8js1fxf5fzbyy6-wcslib-5.19.1
```
