From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.67.1 -> 0.68.0
Date: Sat, 28 Apr 2018 18:31:27 +0000
Message-ID: <39657.c385196722@nixpkgs.nixlore.dev>
In-Reply-To: <39657@nixpkgs.nixlore.dev>
References: <39657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39657#issuecomment-385196722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39657&attempt_id=392b150f-0d73-4945-85e3-bfb9832931ca)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============ 165 passed, 1 deselected, 1 warnings in 27.90 seconds =============
/nix/store/zpj224fj2z075xy31jpm8i63n8a4q66b-homeassistant-0.68.0
```
