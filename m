From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.0b4 -> 3.0.0
Date: Sun, 18 Mar 2018 16:55:38 +0000
Message-ID: <37331.c374015694@nixpkgs.nixlore.dev>
In-Reply-To: <37331@nixpkgs.nixlore.dev>
References: <37331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37331#issuecomment-374015694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37331&attempt_id=cf8b3c8d-9fe9-4b10-af6d-ad070359f371)

Attempted: appdaemon

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ly0l9qnwxcjvyj7fggn12539f50np8ms-appdaemon-3.0.0
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/ly0l9qnwxcjvyj7fggn12539f50np8ms-appdaemon-3.0.0...
wrapping `/nix/store/ly0l9qnwxcjvyj7fggn12539f50np8ms-appdaemon-3.0.0/bin/appdaemon'...
/nix/store/ly0l9qnwxcjvyj7fggn12539f50np8ms-appdaemon-3.0.0
```
