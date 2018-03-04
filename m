From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 20:25:21 +0000
Message-ID: <36108.c370260888@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370260888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=ffd64e54-2c17-45e4-a199-23bbf6624988)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1f08p6qifm56d2b1g26j293y78rj5p1q-appdaemon-3.0.0b4
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/1f08p6qifm56d2b1g26j293y78rj5p1q-appdaemon-3.0.0b4...
wrapping `/nix/store/1f08p6qifm56d2b1g26j293y78rj5p1q-appdaemon-3.0.0b4/bin/appdaemon'...
/nix/store/1f08p6qifm56d2b1g26j293y78rj5p1q-appdaemon-3.0.0b4
/nix/store/8q7xpj7iy4504fvdgfj04gycdxv5dq8x-homeassistant-0.63.3
```
