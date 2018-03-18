From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.0b4 -> 3.0.0
Date: Sun, 18 Mar 2018 19:05:02 +0000
Message-ID: <37331.c374034129@nixpkgs.nixlore.dev>
In-Reply-To: <37331@nixpkgs.nixlore.dev>
References: <37331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37331#issuecomment-374034129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37331&attempt_id=05fda721-b2b5-4adf-8cd4-8d725a830527)

Attempted: appdaemon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0/lib  /nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0/bin
patching script interpreter paths in /nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-appdaemon-3.0.0.drv-0 in /nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0...
wrapping `/nix/store/g5nl9wyz6ry91nr1gcgg4087abs71xss-appdaemon-3.0.0/bin/appdaemon'...
```
