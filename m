From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.keyrings-alt: 2.3 -> 3.1
Date: Sun, 27 May 2018 18:06:37 +0000
Message-ID: <41140.c392351621@nixpkgs.nixlore.dev>
In-Reply-To: <41140@nixpkgs.nixlore.dev>
References: <41140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41140#issuecomment-392351621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41140&attempt_id=16f0ccdd-aebf-405c-b480-f0dc0ae4e6ba)

Attempted: python2.pkgs.keyrings-alt, python3.pkgs.keyrings-alt

Partial log (click to expand)
```
tests/test_pyfs.py .ssssssssssssssssssssssssssssssssssssssssssssssssssss [ 91%]
sssssssssssssssssss                                                      [100%]

=================== 49 passed, 164 skipped in 68.16 seconds ====================
tests/test_pyfs.py .ssssssssssssssssssssssssssssssssssssssssssssssssssss [ 91%]
sssssssssssssssssss                                                      [100%]

=================== 49 passed, 164 skipped in 81.12 seconds ====================
/nix/store/7mx8mg053dkkxg1664gk2i8j2575vv3r-python2.7-keyrings.alt-3.1
/nix/store/x5si2dy2r2f11227z166j8qlyjlxpy4i-python3.6-keyrings.alt-3.1
```
