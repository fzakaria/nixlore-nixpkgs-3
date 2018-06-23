From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seekpath: init at 1.8.1
Date: Sat, 23 Jun 2018 16:07:07 +0000
Message-ID: <42335.c399689384@nixpkgs.nixlore.dev>
In-Reply-To: <42335@nixpkgs.nixlore.dev>
References: <42335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42335#issuecomment-399689384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42335&attempt_id=81732d7f-494d-4f71-9735-1fdd5f722b4f)

Attempted: python2.pkgs.seekpath, python3.pkgs.seekpath

Partial log (click to expand)
```
test_oF_second (seekpath.test_paths_hpkot.TestPaths3D_HPKOT_EdgeCases) ... ok
test_oI_bc (seekpath.test_paths_hpkot.TestPaths3D_HPKOT_EdgeCases) ... ok
test_tI (seekpath.test_paths_hpkot.TestPaths3D_HPKOT_EdgeCases) ... ok
test_supercell (seekpath.test_paths_hpkot.TestPaths3D_HPKOT_Supercell) ... ok
test_symprec (seekpath.test_paths_hpkot.TestSpglibSymprec) ... ok

----------------------------------------------------------------------
Ran 69 tests in 0.212s

OK (skipped=2)
```
