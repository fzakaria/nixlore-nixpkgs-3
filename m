From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1138 -> 0.8.1209
Date: Wed, 04 Jul 2018 06:36:28 +0000
Message-ID: <42999.c402378306@nixpkgs.nixlore.dev>
In-Reply-To: <42999@nixpkgs.nixlore.dev>
References: <42999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42999#issuecomment-402378306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42999&attempt_id=3a48dce0-c981-491f-b3c6-3b68ac9a3413)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlpqjm3nia27yrsvss57828qla6a1x5m-jackett-0.8.1209/bin
patching script interpreter paths in /nix/store/hlpqjm3nia27yrsvss57828qla6a1x5m-jackett-0.8.1209
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: error writing 'standard output': Broken pipe/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input

/nix/store/hlpqjm3nia27yrsvss57828qla6a1x5m-jackett-0.8.1209/share/jackett-0.8.1209/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hlpqjm3nia27yrsvss57828qla6a1x5m-jackett-0.8.1209...
/nix/store/hlpqjm3nia27yrsvss57828qla6a1x5m-jackett-0.8.1209
```
