From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datrie: fix build
Date: Thu, 29 Nov 2018 21:32:02 +0000
Message-ID: <51250.c443000683@nixpkgs.nixlore.dev>
In-Reply-To: <51250@nixpkgs.nixlore.dev>
References: <51250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51250#issuecomment-443000683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51250&attempt_id=f5962a3b-917e-4151-9e9e-ffd4c0f5cbb7)

Attempted: python3Packages.datrie

Partial log (click to expand)
```
    import datrie

tests/test_random.py::test_contains
  /nix/store/23fn8z4l5hqp0ja7ck3hsqndlsd6i9c2-python3.7-hypothesis-3.79.3/lib/python3.7/site-packages/hypothesis/internal/validation.py:151: HypothesisDeprecationWarning: You should remove the average_size argument, because it is deprecated and no longer has any effect.  Please open an issue if the default distribution of examples does not work for you.
    'You should remove the average_size argument, because it is '

-- Docs: https://docs.pytest.org/en/latest/warnings.html
==================== 38 passed, 2 warnings in 3.24 seconds =====================
pytestcachePhase
/nix/store/fypjd4wnfklpwisxb1h40rpii9mj9ya1-python3.7-datrie-0.7.1
```
