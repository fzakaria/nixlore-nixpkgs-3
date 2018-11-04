From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Sun, 04 Nov 2018 22:46:51 +0000
Message-ID: <49764.c435715629@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#issuecomment-435715629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49764&attempt_id=f2915d7c-f464-46ce-b3e3-2795ee768fef)

Attempted: ansible_2_7, ansible-lint

Partial log (click to expand)
```
wrapping `/nix/store/3ls3v2ih5wqn7y72b2w92bafadcchqvy-python3.6-ansible-lint-3.4.23/bin/ansible-lint'...
running install tests
..........................................WARNING: Couldn't open /build/source/test/doesnotexist.yml - No such file or directory
............................................
----------------------------------------------------------------------
Ran 86 tests in 63.424s

OK
/nix/store/baynj3kdq6liw471115ajf62hxg4fmbr-python3.6-ansible-2.7.1
/nix/store/3ls3v2ih5wqn7y72b2w92bafadcchqvy-python3.6-ansible-lint-3.4.23
```
