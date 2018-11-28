From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 01:49:27 +0000
Message-ID: <51080.c442287577@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442287577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=b9d039d0-92aa-4b5b-940f-266291ff25bd)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp, python3.pkgs.pytest-mypy, python2.pkgs.perf, python3.pkgs.perf

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
/nix/store/arh1h4dz8gnq2pkvkzrmhxslmln1zsrh-python2.7-nbval-0.9.1
/nix/store/i6csh64xn36rm459rxkaxbg0ipkjppmv-python3.7-nbval-0.9.1
/nix/store/315f1lyiqal9xa620145bvz582r2liaa-python2.7-multiset-2.1.1
/nix/store/lz5qvbyw7isfkxkhinwnrqa1wr32fi54-python3.7-multiset-2.1.1
/nix/store/rdslk68v5ngc978cbwgqxfkdk80jq8zp-python3.7-matchpy-0.4.6
/nix/store/lvjdlhh1aplgbrzar1ycv1y51wps9dld-python2.7-hopcroftkarp-1.2.4
/nix/store/47q56s8m2zvs22pb8izrq735r9ri7fai-python3.7-hopcroftkarp-1.2.4
/nix/store/xnwdhlfsxyhmxj9dgr6nm6p47b1d3w2k-python3.7-pytest-mypy-0.3.2
/nix/store/lzkb6rd6z4n9d2nq4gak2j1wyh5xhsxi-python2.7-perf-1.5.1
/nix/store/lg5nf6rh4s83p600xgxia4kqhvvjxjdq-python3.7-perf-1.5.1
```
