From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: 10.1.0 -> 10.2.1
Date: Tue, 19 Jun 2018 16:10:05 +0000
Message-ID: <42238.c398455949@nixpkgs.nixlore.dev>
In-Reply-To: <42238@nixpkgs.nixlore.dev>
References: <42238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42238#issuecomment-398455949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42238&attempt_id=dad72436-3d5d-40b1-b199-92658af3e177)

Attempted: wakatime

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed wakatime-10.2.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1/lib  /nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1/bin
patching script interpreter paths in /nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1
checking for references to /build in /nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1...
wrapping `/nix/store/sx5vrypnxx4nwxi78bbwz9kg2wypm8sm-wakatime-10.2.1/bin/wakatime'...
```
