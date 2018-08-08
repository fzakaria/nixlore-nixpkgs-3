From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2018-06-15 -> 1.0
Date: Wed, 08 Aug 2018 12:03:04 +0000
Message-ID: <44716.c411381665@nixpkgs.nixlore.dev>
In-Reply-To: <44716@nixpkgs.nixlore.dev>
References: <44716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44716#issuecomment-411381665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44716&attempt_id=886ce42f-780f-45fa-bed7-99b312cf7972)

Attempted: bloaty

Partial log (click to expand)
```
Total Test time (real) =   1.36 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0
shrinking /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0/bin/bloaty
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0/lib  /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0/bin
patching script interpreter paths in /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0
checking for references to /build in /nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0...
/nix/store/fzhgdjz2rpwz5lhxidisy4kn8d5lvy0r-bloaty-1.0
```
