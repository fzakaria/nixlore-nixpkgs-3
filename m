From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.4.6 -> 3.5.0
Date: Sat, 09 Jun 2018 22:12:14 +0000
Message-ID: <41746.c396002346@nixpkgs.nixlore.dev>
In-Reply-To: <41746@nixpkgs.nixlore.dev>
References: <41746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41746#issuecomment-396002346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41746&attempt_id=58ec1104-c48d-471c-82ed-8354c934ff8b)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kc02nxqkdzagr84bivqvrsi0gnl1d9i-antibody-3.5.0-bin/bin
patching script interpreter paths in /nix/store/8kc02nxqkdzagr84bivqvrsi0gnl1d9i-antibody-3.5.0-bin
checking for references to /build in /nix/store/8kc02nxqkdzagr84bivqvrsi0gnl1d9i-antibody-3.5.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/l7n5v2l15f0c6cq22fvx6g7s1rgg5s74-antibody-3.5.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l7n5v2l15f0c6cq22fvx6g7s1rgg5s74-antibody-3.5.0
/nix/store/l7n5v2l15f0c6cq22fvx6g7s1rgg5s74-antibody-3.5.0/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/l7n5v2l15f0c6cq22fvx6g7s1rgg5s74-antibody-3.5.0...
/nix/store/8kc02nxqkdzagr84bivqvrsi0gnl1d9i-antibody-3.5.0-bin
```
