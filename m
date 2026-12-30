From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Wed, 30 Dec 2026 11:36:53 +0000
Message-ID: <567590.c8219592581@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#issuecomment-8219592581
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin failure is due to `fastmcp` failing tests on Darwin.

```
> =========================== short test summary info ============================
> FAILED tests/server/http/test_sse_host_origin_protection.py::TestSSEMessageEndpoint::test_rejects_unlisted_host_or_origin_for_open_session[hea…
> FAILED tests/server/http/test_sse_host_origin_protection.py::TestSSEMessageEndpoint::test_rejects_unlisted_host_or_origin_for_open_session[hea…
> ===== 2 failed, 6877 passed, 10 skipped, 14 xfailed, 42 warnings in 40.31s =====
```
