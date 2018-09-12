From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 3.0.4 -> 4.0.4, fix tests
Date: Wed, 12 Sep 2018 23:05:47 +0000
Message-ID: <46585.c420827234@nixpkgs.nixlore.dev>
In-Reply-To: <46585@nixpkgs.nixlore.dev>
References: <46585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46585#issuecomment-420827234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46585&attempt_id=27965b3b-7006-4997-80df-3dcbb1530f28)

Attempted: mitmproxy

Partial log (click to expand)
```
test/release/test_cibuild.py ..................

=============================== warnings summary ===============================
test/mitmproxy/utils/test_debug.py::test_dump_info
  /build/source/mitmproxy/utils/debug.py:70: RuntimeWarning: coroutine 'Script.watcher' was never awaited
    gc.collect()

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============ 1392 passed, 1 deselected, 1 warnings in 86.55 seconds ============
/nix/store/n4m94adnz40abbcjy7r0ad2irqhjxdl4-python3.6-mitmproxy-4.0.4
```
