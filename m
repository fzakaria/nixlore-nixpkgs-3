From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox: 0.74 -> 0.74-2
Date: Sun, 11 Nov 2018 03:07:50 +0000
Message-ID: <50216.c437639917@nixpkgs.nixlore.dev>
In-Reply-To: <50216@nixpkgs.nixlore.dev>
References: <50216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50216#issuecomment-437639917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50216&attempt_id=efad9604-1d49-41f3-bb47-f85f0f2edd06)

Attempted: SDL_sound, dosbox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2
shrinking /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2/bin/dosbox
gzipping man pages under /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2/bin
patching script interpreter paths in /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2
checking for references to /build in /nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2...
/nix/store/6xswwv00kacyg5i2khfnwv8jv9psyskq-SDL_sound-1.0.3
/nix/store/zxb93822jh8vanbxhh5dn4bmr975c3rr-dosbox-0.74-2
```
