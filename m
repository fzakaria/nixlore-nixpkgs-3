From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 3.0.4 -> 4.0.4, fix tests
Date: Wed, 12 Sep 2018 23:08:53 +0000
Message-ID: <46585.c420827859@nixpkgs.nixlore.dev>
In-Reply-To: <46585@nixpkgs.nixlore.dev>
References: <46585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46585#issuecomment-420827859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46585&attempt_id=b010d941-1a4b-4936-b817-5942b1ea0ec8)

Attempted: mitmproxy

Partial log (click to expand)
```
test/release/test_cibuild.py ..................

=============================== warnings summary ===============================
test/mitmproxy/tools/console/test_defaultkeys.py::test_commands_exist
  /build/source/mitmproxy/optmanager.py:110: RuntimeWarning: coroutine 'Script.watcher' was never awaited
    self.changed.send(self, updated={name})

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========== 1392 passed, 1 deselected, 1 warnings in 214.24 seconds ============
/nix/store/8lfvk243209wyz04sj1lqbylcal2avic-python3.6-mitmproxy-4.0.4
```
