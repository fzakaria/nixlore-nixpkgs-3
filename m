From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.66.1 -> 0.67.0
Date: Sat, 14 Apr 2018 11:25:07 +0000
Message-ID: <38931.c381322498@nixpkgs.nixlore.dev>
In-Reply-To: <38931@nixpkgs.nixlore.dev>
References: <38931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38931#issuecomment-381322498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38931&attempt_id=6d7ef176-e1fb-49c8-b646-9472bf50feb4)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============ 165 passed, 1 deselected, 1 warnings in 27.84 seconds =============
/nix/store/122psj6iz4n42dzskg1n0rcbsl9nrqa8-homeassistant-0.67.0
```
