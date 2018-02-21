From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Wed, 21 Feb 2018 09:22:36 +0000
Message-ID: <35245.c367262376@nixpkgs.nixlore.dev>
In-Reply-To: <35245@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#issuecomment-367262376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35245&attempt_id=ab67fb64-b424-4f71-b24f-574044c57873)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01
gzipping man pages under /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01/lib  /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01/bin
patching script interpreter paths in /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01
checking for references to /build in /nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01...
wrapping `/nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01/bin/pulseaudio-dlna'...
/nix/store/qshwzrbg28wsbym3hy4glkd7xs5v2kqj-python2.7-notify2-0.3.1
/nix/store/mnc59qrqx5mgb0fbr6w3k5bwjg30i669-python3.6-notify2-0.3.1
/nix/store/pypzyhi80q7bwm55c1bd3gib1c11jwdg-pulseaudio-dlna-2017-11-01
```
