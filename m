From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.66.1 -> 0.67.0
Date: Sat, 14 Apr 2018 11:19:53 +0000
Message-ID: <38931.c381322228@nixpkgs.nixlore.dev>
In-Reply-To: <38931@nixpkgs.nixlore.dev>
References: <38931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38931#issuecomment-381322228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38931&attempt_id=255d8674-b63e-471b-a293-915ec1c4ff44)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============= 165 passed, 1 deselected, 1 warnings in 4.10 seconds =============
/nix/store/agavclxsq7w9bd1wgwf1f1y2w9g0v3gg-homeassistant-0.67.0
```
