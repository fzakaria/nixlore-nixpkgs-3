From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 15:48:24 +0000
Message-ID: <41118.c392341479@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392341479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=fb3e7d43-994c-43de-bdda-435f9142e002)

Attempted: python3.pkgs.libversion, python2.pkgs.rubymarshal, python3.pkgs.rubymarshal

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.libversion

Partial log (click to expand)
```
test_pyversion_compare_lg (tests.test_pyversion.TestLibVersion) ... ok
test_pyversion_compare_ne (tests.test_pyversion.TestLibVersion) ... ok

----------------------------------------------------------------------
Ran 8 tests in 0.001s

OK
/nix/store/2zhl18c1d8hl7wmdvyhvymaznghz2ywq-python3.6-libversion-1.0.0
/nix/store/1vb14av9kp89ws5vsxnrfniizz58bjg2-python2.7-rubymarshal-1.0.3
/nix/store/7my5xhnviflb7bj5lby8my31jngqsy2a-python3.6-rubymarshal-1.0.3
```
