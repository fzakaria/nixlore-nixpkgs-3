From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 05:19:34 +0000
Message-ID: <39185.c382980010@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185#issuecomment-382980010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39185&attempt_id=bfa1ad7d-7169-460a-a61c-da40b66b34e9)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============= 165 passed, 1 deselected, 1 warnings in 4.54 seconds =============
/nix/store/bkx2jf3fgxgjdmzd53q4i99y90d7kw51-homeassistant-0.67.1
```
