From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.15 -> 5.18
Date: Sat, 10 Mar 2018 01:33:46 +0000
Message-ID: <36716.c371991261@nixpkgs.nixlore.dev>
In-Reply-To: <36716@nixpkgs.nixlore.dev>
References: <36716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36716#issuecomment-371991261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36716&attempt_id=9ef9694a-a521-449b-a8d8-af9a2efe66aa)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18
shrinking /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18/lib/libwcs.so.5.18
shrinking /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18/bin/fitshdr
gzipping man pages under /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18/lib  /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18/bin
patching script interpreter paths in /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18
checking for references to /build in /nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18...
/nix/store/pr88acrgc8w11q3p8407w7v0kwd2asq8-wcslib-5.18
```
