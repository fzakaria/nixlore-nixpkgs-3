From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 05:25:22 +0000
Message-ID: <39185.c382980993@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185#issuecomment-382980993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39185&attempt_id=4cfaa09d-abdf-4e4a-8728-e83eafa14f4e)

Attempted: home-assistant

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/components/test_init.py::TestComponentsCore::test_turn_on_to_not_block_for_domains_without_service
  /nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/lib/python3.6/unittest/case.py:605: RuntimeWarning: coroutine 'test_turn_on_to_not_block_for_domains_without_serv' was never awaited
    testMethod()

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
============ 165 passed, 1 deselected, 1 warnings in 28.74 seconds =============
/nix/store/cgwvfzwgnkza1w8i4kmz915kw4amvzwi-homeassistant-0.67.1
```
