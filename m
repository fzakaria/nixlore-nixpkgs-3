From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Paperwork update
Date: Mon, 09 Mar 2020 22:25:42 +0000
Message-ID: <82187.c596808685@nixpkgs.nixlore.dev>
In-Reply-To: <82187@nixpkgs.nixlore.dev>
References: <82187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82187#issuecomment-596808685
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes sense to skip these tests for `aarch64-linux`:

```
FAILED tests/tests_cuneiform.py::TestContext::test_version - AttributeError: ...
FAILED tests/tests_cuneiform.py::TestContext::test_langs - AssertionError: as...
```
