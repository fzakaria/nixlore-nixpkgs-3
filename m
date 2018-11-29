From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: fix build
Date: Thu, 29 Nov 2018 21:32:28 +0000
Message-ID: <51250.c443000811@nixpkgs.nixlore.dev>
In-Reply-To: <51250@nixpkgs.nixlore.dev>
References: <51250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51250#issuecomment-443000811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51250&attempt_id=4a3b87e8-9e47-4e37-b4bf-1c74619b4fe3)

Attempted: python3Packages.datrie

Partial log (click to expand)
```
    import datrie

tests/test_random.py::test_contains
  /nix/store/lpfwfnhd3h73c6mga4f2mrafsnxj1g7z-python3.7-hypothesis-3.79.3/lib/python3.7/site-packages/hypothesis/internal/validation.py:151: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    'You should remove the average_size argument, because it is '

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 38 passed, 2 warnings in 6.04 seconds =====================
pytestcachePhase
/nix/store/5lmlw8qams6707rq9mh330f4gi48qmfx-python3.7-datrie-0.7.1
```
