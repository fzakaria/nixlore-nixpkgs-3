From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 16:55:44 +0000
Message-ID: <51080.c442134130@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442134130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=143c0345-0e9c-49f2-9082-185cfa238158)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.matchpy, python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
pytestcachePhase
/nix/store/j1ian5g7za86akpvm920h5gh4gq8r1j5-python2.7-astunparse-1.6.1
/nix/store/m44xsxdjlywaj8zj2v7hd3j63m7z8kgc-python3.7-astunparse-1.6.1
/nix/store/3wyfpmr7k9rl9sagvij4rds58lp95f19-python2.7-nbval-0.9.1
/nix/store/ks37501f3y6q6a1klmcymmjafycc95hf-python3.7-nbval-0.9.1
/nix/store/315f1lyiqal9xa620145bvz582r2liaa-python2.7-multiset-2.1.1
/nix/store/lz5qvbyw7isfkxkhinwnrqa1wr32fi54-python3.7-multiset-2.1.1
/nix/store/rdslk68v5ngc978cbwgqxfkdk80jq8zp-python3.7-matchpy-0.4.6
/nix/store/lvjdlhh1aplgbrzar1ycv1y51wps9dld-python2.7-hopcroftkarp-1.2.4
/nix/store/47q56s8m2zvs22pb8izrq735r9ri7fai-python3.7-hopcroftkarp-1.2.4
```
