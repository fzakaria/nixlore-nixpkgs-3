From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Mon, 05 Mar 2018 01:58:24 +0000
Message-ID: <36108.c370288715@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370288715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=fb269248-d4d1-4540-82c3-7a134467ee85)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/f9l9yl6rsa8064ywjskm67ri6khxvgm4-appdaemon-3.0.0b4/lib  /nix/store/f9l9yl6rsa8064ywjskm67ri6khxvgm4-appdaemon-3.0.0b4/bin
patching script interpreter paths in /nix/store/f9l9yl6rsa8064ywjskm67ri6khxvgm4-appdaemon-3.0.0b4
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/f9l9yl6rsa8064ywjskm67ri6khxvgm4-appdaemon-3.0.0b4...
wrapping `/nix/store/f9l9yl6rsa8064ywjskm67ri6khxvgm4-appdaemon-3.0.0b4/bin/appdaemon'...
[31;1merror:[0m build of '/nix/store/vvrgjyj7n7za0gh09k4c8842jy2dk0id-homeassistant-0.63.3.drv' failed
```
