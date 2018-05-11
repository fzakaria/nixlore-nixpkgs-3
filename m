From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Fri, 11 May 2018 19:57:20 +0000
Message-ID: <40375.c388470055@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388470055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40375&attempt_id=f939d6cc-aabc-46cb-a910-52dba70458fe)

Attempted: home-assistant

Partial log (click to expand)
```
tests/components/test_websocket_api.py ..............                    [100%]

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
=================== 168 passed, 1 warnings in 18.92 seconds ====================
/nix/store/jic9dgr855x0y645czsagsms01p4c67i-homeassistant-0.69.0
```
