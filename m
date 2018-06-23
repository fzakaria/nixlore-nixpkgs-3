From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seekpath: init at 1.8.1
Date: Sat, 23 Jun 2018 16:03:47 +0000
Message-ID: <42335.c399689134@nixpkgs.nixlore.dev>
In-Reply-To: <42335@nixpkgs.nixlore.dev>
References: <42335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42335#issuecomment-399689134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42335&attempt_id=560e7eda-4d9b-4c33-87eb-29f46d225b90)

Attempted: python2.pkgs.seekpath, python3.pkgs.seekpath

Partial log (click to expand)
```
test_primitive_bcc (seekpath.hpkot.test_get_primitive.TestGetPrimitive) ... ok
test_primitive_oA (seekpath.hpkot.test_get_primitive.TestGetPrimitive) ... ok
test_primitive_oA_with_wrapping (seekpath.hpkot.test_get_primitive.TestGetPrimitive) ... ok

----------------------------------------------------------------------
Ran 69 tests in 1.710s

OK (skipped=2)
/nix/store/c5mpc7as668fc58rrsv4hwbi8khgf0bb-python2.7-seekpath-1.8.1
/nix/store/qqszn5bl4fgbjay6yyd3gzxpc6b6my4d-python3.6-seekpath-1.8.1
```
