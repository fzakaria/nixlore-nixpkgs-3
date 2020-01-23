From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.sentry-sdk: 0.13.5 -> 0.14.0
Date: Thu, 23 Jan 2020 02:19:20 +0000
Message-ID: <78329.r347026968@nixpkgs.nixlore.dev>
In-Reply-To: <78329@nixpkgs.nixlore.dev>
References: <78329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78329#pullrequestreview-347026968
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
builder for '/nix/store/fnn7p2zsqzg1qj4l8hmxzsp3w7cvmj6m-python3.7-sentry-sdk-0.14.0.drv' failed with exit code 1; last 10 log lines:
      from trytond.exceptions import TrytonException  # type: ignore
  ModuleNotFoundError: No module named 'trytond'


    save(v)
  ----------------------------------------------------------------------
  Ran 1 test in 0.001s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
cannot build derivation '/nix/store/i9s7mz9z8n0ii3cyl0jznfqmc8wj5wbg-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/i9s7mz9z8n0ii3cyl0jznfqmc8wj5wbg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78329
1 package marked as broken and skipped:
python38Packages.sentry-sdk

1 package failed to build:
python37Packages.sentry-sdk

2 package built:
octoprint python27Packages.sentry-sdk
```
