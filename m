From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 20:14:21 +0000
Message-ID: <51080.c442201173@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442201173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=61926ea3-68e4-45c2-aa34-960f42990557)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp, python3.pkgs.pytest-mypy, python2.pkgs.perf, python3.pkgs.perf

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
/nix/store/3wyfpmr7k9rl9sagvij4rds58lp95f19-python2.7-nbval-0.9.1
/nix/store/ks37501f3y6q6a1klmcymmjafycc95hf-python3.7-nbval-0.9.1
/nix/store/315f1lyiqal9xa620145bvz582r2liaa-python2.7-multiset-2.1.1
/nix/store/lz5qvbyw7isfkxkhinwnrqa1wr32fi54-python3.7-multiset-2.1.1
/nix/store/rdslk68v5ngc978cbwgqxfkdk80jq8zp-python3.7-matchpy-0.4.6
/nix/store/lvjdlhh1aplgbrzar1ycv1y51wps9dld-python2.7-hopcroftkarp-1.2.4
/nix/store/47q56s8m2zvs22pb8izrq735r9ri7fai-python3.7-hopcroftkarp-1.2.4
/nix/store/xnwdhlfsxyhmxj9dgr6nm6p47b1d3w2k-python3.7-pytest-mypy-0.3.2
/nix/store/lzkb6rd6z4n9d2nq4gak2j1wyh5xhsxi-python2.7-perf-1.5.1
/nix/store/lg5nf6rh4s83p600xgxia4kqhvvjxjdq-python3.7-perf-1.5.1
```
