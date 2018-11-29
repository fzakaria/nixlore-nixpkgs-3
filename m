From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] jackett: 0.10.434 -> 0.10.471
Date: Thu, 29 Nov 2018 21:30:57 +0000
Message-ID: <51169.c443000346@nixpkgs.nixlore.dev>
In-Reply-To: <51169@nixpkgs.nixlore.dev>
References: <51169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51169#issuecomment-443000346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51169&attempt_id=6de5c145-984e-4c0a-a520-e7b969586cb0)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxvfgz6f4swcpswyqi91x51w22admsz7-jackett-0.10.471/bin
patching script interpreter paths in /nix/store/dxvfgz6f4swcpswyqi91x51w22admsz7-jackett-0.10.471
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: /nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
error writing 'standard output': Broken pipe
/nix/store/dxvfgz6f4swcpswyqi91x51w22admsz7-jackett-0.10.471/share/jackett-0.10.471/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dxvfgz6f4swcpswyqi91x51w22admsz7-jackett-0.10.471...
/nix/store/dxvfgz6f4swcpswyqi91x51w22admsz7-jackett-0.10.471
```
