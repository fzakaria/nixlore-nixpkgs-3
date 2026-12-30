From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.4.7 -> 3.4.18
Date: Wed, 30 Dec 2026 11:42:33 +0000
Message-ID: <609134.c8219728954@nixpkgs.nixlore.dev>
In-Reply-To: <609134@nixpkgs.nixlore.dev>
References: <609134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609134#issuecomment-8219728954
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on Linux, but still fails for me on Darwin:

```
> =========================== short test summary info ============================
> FAILED tests/server/http/test_sse_host_origin_protection.py::TestSSEMessageEndpoint::test_rejects_unlisted_host_or_origin_for_open_session[hea…
> FAILED tests/server/http/test_sse_host_origin_protection.py::TestSSEMessageEndpoint::test_rejects_unlisted_host_or_origin_for_open_session[hea…
> ===== 2 failed, 6877 passed, 10 skipped, 14 xfailed, 42 warnings in 40.31s =====
```
