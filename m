From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: init at 1.7
Date: Tue, 03 Jul 2018 02:48:13 +0000
Message-ID: <42353.c401996753@nixpkgs.nixlore.dev>
In-Reply-To: <42353@nixpkgs.nixlore.dev>
References: <42353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42353#issuecomment-401996753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42353&attempt_id=70e0a6e6-70ac-4df5-b566-b146d016e3a2)

Attempted: python2.pkgs.python-prctl, python3.pkgs.python-prctl

Partial log (click to expand)
```
Test manipulation of the timestamp counter flag ... ok
test_unalign (test_prctl.PrctlTest)
Test manipulation of the unaligned access setting ... ok

----------------------------------------------------------------------
Ran 26 tests in 0.022s

OK (skipped=4)
/nix/store/81vnh7ffwrxv9j1ya8y71128f79zrw4y-python2.7-python-prctl-1.7
/nix/store/wsdv08dhs9cjb9bd7sgmi7h0aw5v34bc-python3.6-python-prctl-1.7
```
