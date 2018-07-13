From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1209 -> 0.9.1
Date: Fri, 13 Jul 2018 09:41:14 +0000
Message-ID: <43467.c404782679@nixpkgs.nixlore.dev>
In-Reply-To: <43467@nixpkgs.nixlore.dev>
References: <43467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43467#issuecomment-404782679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43467&attempt_id=41324446-fdcf-4cac-b846-657ac9c7ae26)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6q903hncn70hgsw5j3056kay9ibwwc3b-jackett-0.9.1/bin
patching script interpreter paths in /nix/store/6q903hncn70hgsw5j3056kay9ibwwc3b-jackett-0.9.1
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: /nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
error writing 'standard output': Broken pipe
/nix/store/6q903hncn70hgsw5j3056kay9ibwwc3b-jackett-0.9.1/share/jackett-0.9.1/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6q903hncn70hgsw5j3056kay9ibwwc3b-jackett-0.9.1...
/nix/store/6q903hncn70hgsw5j3056kay9ibwwc3b-jackett-0.9.1
```
