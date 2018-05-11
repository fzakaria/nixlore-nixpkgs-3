From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Fri, 11 May 2018 19:08:30 +0000
Message-ID: <40375.c388458159@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388458159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40375&attempt_id=63b04eb3-eac0-4666-9ea6-ece9597286ff)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_websocket_api.py ..............                    [100%]

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
==================== 168 passed, 1 warnings in 3.51 seconds ====================
/nix/store/a03jqp94n02mpplapqqd7kclqpa83anp-homeassistant-0.69.0
```
