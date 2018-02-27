From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: 2.0.14 -> 2.1.7
Date: Tue, 27 Feb 2018 15:07:28 +0000
Message-ID: <35861.c368908806@nixpkgs.nixlore.dev>
In-Reply-To: <35861@nixpkgs.nixlore.dev>
References: <35861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35861#issuecomment-368908806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35861&attempt_id=c1afaf0e-ecaa-450b-a32c-47e0a070143c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7
shrinking /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin/solns2out
shrinking /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin/mzn-fzn
shrinking /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin/mzn2fzn_test
shrinking /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin/mzn2doc
shrinking /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin/mzn2fzn
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/lib  /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7/bin 
patching script interpreter paths in /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7
checking for references to /tmp/nix-build-minizinc-2.1.7.drv-0 in /nix/store/bjxi9sdz068kd74wjal05kmndgq51qdh-minizinc-2.1.7...
```
