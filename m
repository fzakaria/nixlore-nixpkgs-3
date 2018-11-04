From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Sun, 04 Nov 2018 22:45:20 +0000
Message-ID: <49764.c435715509@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#issuecomment-435715509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49764&attempt_id=70f124d1-3d59-4af9-be89-b47cdd56211b)

Attempted: ansible_2_7, ansible-lint

Partial log (click to expand)
```
wrapping `/nix/store/2shcbr5f4qjpkgblzngihk8j45s76kgv-python3.6-ansible-lint-3.4.23/bin/ansible-lint'...
running install tests
..........................................WARNING: Couldn't open /build/source/test/doesnotexist.yml - No such file or directory
............................................
----------------------------------------------------------------------
Ran 86 tests in 34.807s

OK
/nix/store/dp81rc3xigwfvq4g4i1ai26zx4cb27bx-python3.6-ansible-2.7.1
/nix/store/2shcbr5f4qjpkgblzngihk8j45s76kgv-python3.6-ansible-lint-3.4.23
```
