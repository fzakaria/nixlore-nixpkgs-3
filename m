From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 0.9.9 -> 0.9.10
Date: Wed, 08 Aug 2018 09:06:26 +0000
Message-ID: <44686.c411339111@nixpkgs.nixlore.dev>
In-Reply-To: <44686@nixpkgs.nixlore.dev>
References: <44686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44686#issuecomment-411339111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44686&attempt_id=6a41bd7c-a11c-477a-87e0-231b17a994a8)

Attempted: sigil

Partial log (click to expand)
```
shrinking /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/lib/sigil/libsigilgumbo.so
shrinking /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/lib/sigil/sigil
shrinking /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/lib/sigil/libhunspell.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/lib  /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/bin
patching script interpreter paths in /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10
/nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10/bin/.sigil-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10...
postPatchMkspecs
/nix/store/dfx0b5514ig57liy1bn67s1c52hks4p3-sigil-0.9.10
```
