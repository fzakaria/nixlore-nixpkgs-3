From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libversion: 2.7.0 -> 2.8.1; py-libversion: 1.0.0 -> 1.1.2
Date: Wed, 31 Oct 2018 18:20:26 +0000
Message-ID: <49502.c434795171@nixpkgs.nixlore.dev>
In-Reply-To: <49502@nixpkgs.nixlore.dev>
References: <49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49502#issuecomment-434795171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49502&attempt_id=01d962fe-e3a3-45fa-8559-a2d68d5d8719)

Attempted: python3.pkgs.libversion

Partial log (click to expand)
```
test_pyversion_compare_flag_any_is_patch (tests.test_pyversion.TestLibVersion) ... ok
test_pyversion_compare_flag_p_is_patch (tests.test_pyversion.TestLibVersion) ... ok
test_pyversion_compare_lg (tests.test_pyversion.TestLibVersion) ... ok
test_pyversion_compare_ne (tests.test_pyversion.TestLibVersion) ... ok

----------------------------------------------------------------------
Ran 8 tests in 0.002s

OK
/nix/store/7hcc6zp116z6f8gir8wndnj5s6wmyxb1-python3.6-libversion-1.1.2
```
