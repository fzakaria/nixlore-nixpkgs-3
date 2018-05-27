From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 16:11:56 +0000
Message-ID: <41118.c392343974@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392343974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=d48e97e2-6ffd-4972-924a-170bff038f01)

Attempted: python3.pkgs.libversion, python2.pkgs.rubymarshal, python3.pkgs.rubymarshal

Partial log (click to expand)
```
test_pyversion_compare_lg (tests.test_pyversion.TestLibVersion) ... ok
test_pyversion_compare_ne (tests.test_pyversion.TestLibVersion) ... ok

----------------------------------------------------------------------
Ran 8 tests in 0.001s

OK
/nix/store/dih3mqz21dsqbf2w49l5zgxy4rgnivnp-python3.6-libversion-1.0.0
/nix/store/pgwl2wpa5r287kkc0mdlqc69f2gf9cmd-python2.7-rubymarshal-1.0.3
/nix/store/4ri8aci7r8wpxkqylj36qc0fvl6y4cl0-python3.6-rubymarshal-1.0.3
```
