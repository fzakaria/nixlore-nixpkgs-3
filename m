From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.67.1 -> 0.68.0
Date: Sat, 28 Apr 2018 18:26:08 +0000
Message-ID: <39657.c385196371@nixpkgs.nixlore.dev>
In-Reply-To: <39657@nixpkgs.nixlore.dev>
References: <39657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39657#issuecomment-385196371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39657&attempt_id=ef545f6a-e45b-404e-839b-d74b22538f7d)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============= 165 passed, 1 deselected, 1 warnings in 4.65 seconds =============
/nix/store/p8si753j6qxy7jxm7cdd1vsq5b6jndwf-homeassistant-0.68.0
```
