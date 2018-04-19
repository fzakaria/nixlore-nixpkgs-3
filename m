From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.0 -> 3.0.1
Date: Thu, 19 Apr 2018 07:03:11 +0000
Message-ID: <39139.c382632260@nixpkgs.nixlore.dev>
In-Reply-To: <39139@nixpkgs.nixlore.dev>
References: <39139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39139#issuecomment-382632260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39139&attempt_id=5f7a0c46-d194-45f4-9553-d5362078310a)

Attempted: appdaemon

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1ar698053f9n18jincrxkw954ngx22mn-appdaemon-3.0.1
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: write error: Broken pipe
checking for references to /build in /nix/store/1ar698053f9n18jincrxkw954ngx22mn-appdaemon-3.0.1...
wrapping `/nix/store/1ar698053f9n18jincrxkw954ngx22mn-appdaemon-3.0.1/bin/appdaemon'...
/nix/store/1ar698053f9n18jincrxkw954ngx22mn-appdaemon-3.0.1
```
