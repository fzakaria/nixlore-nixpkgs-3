From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: init at 1.7
Date: Tue, 03 Jul 2018 02:47:40 +0000
Message-ID: <42353.c401996674@nixpkgs.nixlore.dev>
In-Reply-To: <42353@nixpkgs.nixlore.dev>
References: <42353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42353#issuecomment-401996674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42353&attempt_id=252699df-2ac8-4e46-b818-61d3a2f3edef)

Attempted: python2.pkgs.python-prctl, python3.pkgs.python-prctl

Partial log (click to expand)
```
Test manipulation of the timestamp counter flag ... ok
test_unalign (test_prctl.PrctlTest)
Test manipulation of the unaligned access setting ... ok

----------------------------------------------------------------------
Ran 26 tests in 0.005s

OK (skipped=4)
/nix/store/a9hvh8w3fwnysc91vna0zlqrija8pvhv-python2.7-python-prctl-1.7
/nix/store/jfhm4909ndmswkcjqjcpsfk462bbqdrm-python3.6-python-prctl-1.7
```
