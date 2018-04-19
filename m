From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.0 -> 3.0.1
Date: Thu, 19 Apr 2018 13:55:27 +0000
Message-ID: <39139.c382745107@nixpkgs.nixlore.dev>
In-Reply-To: <39139@nixpkgs.nixlore.dev>
References: <39139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39139#issuecomment-382745107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39139&attempt_id=42dced20-6047-437c-b465-78c6f8814986)

Attempted: appdaemon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1/lib  /nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1/bin
patching script interpreter paths in /nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1...
wrapping `/nix/store/wmwn54yjhv41icj9mrggd0xl431q1pi5-appdaemon-3.0.1/bin/appdaemon'...
```
