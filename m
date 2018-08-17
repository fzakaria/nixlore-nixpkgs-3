From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.9.1 -> 0.9.41
Date: Fri, 17 Aug 2018 08:01:38 +0000
Message-ID: <45209.c413789518@nixpkgs.nixlore.dev>
In-Reply-To: <45209@nixpkgs.nixlore.dev>
References: <45209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45209#issuecomment-413789518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45209&attempt_id=56d6f42b-37d2-446a-85f1-016858dedfad)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/68c17mzk6qgsnd4cb067gq6qddinc3wx-jackett-0.9.41/bin
patching script interpreter paths in /nix/store/68c17mzk6qgsnd4cb067gq6qddinc3wx-jackett-0.9.41
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/68c17mzk6qgsnd4cb067gq6qddinc3wx-jackett-0.9.41/share/jackett-0.9.41/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/68c17mzk6qgsnd4cb067gq6qddinc3wx-jackett-0.9.41
```
