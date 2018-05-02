From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.68.0 -> 0.68.1
Date: Wed, 02 May 2018 13:59:25 +0000
Message-ID: <39855.c385987189@nixpkgs.nixlore.dev>
In-Reply-To: <39855@nixpkgs.nixlore.dev>
References: <39855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39855#issuecomment-385987189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39855&attempt_id=f9e1780f-556b-4e3e-b7b2-f681f8f69523)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============ 165 passed, 1 deselected, 1 warnings in 27.86 seconds =============
/nix/store/s99ws5xywpfwf4npm5ap9x25pcicn0jq-homeassistant-0.68.1
```
