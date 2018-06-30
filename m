From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.5.0 -> 3.5.1
Date: Sat, 30 Jun 2018 17:04:45 +0000
Message-ID: <42818.c401553649@nixpkgs.nixlore.dev>
In-Reply-To: <42818@nixpkgs.nixlore.dev>
References: <42818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42818#issuecomment-401553649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42818&attempt_id=f959c7eb-4f76-4906-b975-69da382aee28)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f8w6kciqzisvc6nnhjwwmqbr6rmv64l2-antibody-3.5.1-bin/bin
patching script interpreter paths in /nix/store/f8w6kciqzisvc6nnhjwwmqbr6rmv64l2-antibody-3.5.1-bin
checking for references to /build in /nix/store/f8w6kciqzisvc6nnhjwwmqbr6rmv64l2-antibody-3.5.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/igq9phf92fmgw7lk2bw344gkkzpqwb2y-antibody-3.5.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/igq9phf92fmgw7lk2bw344gkkzpqwb2y-antibody-3.5.1
/nix/store/igq9phf92fmgw7lk2bw344gkkzpqwb2y-antibody-3.5.1/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/igq9phf92fmgw7lk2bw344gkkzpqwb2y-antibody-3.5.1...
/nix/store/f8w6kciqzisvc6nnhjwwmqbr6rmv64l2-antibody-3.5.1-bin
```
