From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python on Nix tests
Date: Wed, 22 Apr 2020 18:14:53 +0000
Message-ID: <85793.r398454143@nixpkgs.nixlore.dev>
In-Reply-To: <85793@nixpkgs.nixlore.dev>
References: <85793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85793#pullrequestreview-398454143
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-85793]$ nix-build ./nixpkgs/ -A python38.tests.nixenv-venv
these derivations will be built:
  /nix/store/zqcgfwj2x21yc3yn5x2cplhd7n746i2h-python3-3.8.2-env.drv
  /nix/store/msicpycvg075am99zl2yksqp1ykk7d15-python3-3.8.2-venv.drv
  /nix/store/2z9bp5hnscznywiplca9bknwpijgpql7-python3-3.8.2-tests-nixenv-venv.drv
building '/nix/store/zqcgfwj2x21yc3yn5x2cplhd7n746i2h-python3-3.8.2-env.drv'...
created 4 symlinks in user environment
building '/nix/store/msicpycvg075am99zl2yksqp1ykk7d15-python3-3.8.2-venv.drv'...
building '/nix/store/2z9bp5hnscznywiplca9bknwpijgpql7-python3-3.8.2-tests-nixenv-venv.drv'...
test_base_prefix (test_python.TestCasePython) ... ok
test_interpreter (test_python.TestCasePython) ... ok
test_prefix (test_python.TestCasePython) ... ok
test_python_version (test_python.TestCasePython) ... ok
test_site_prefix (test_python.TestCasePython) ... ok

----------------------------------------------------------------------
Ran 5 tests in 0.000s

OK
/nix/store/vgk3dzw6smq6w722d5iaapmirwdchy1f-python3-3.8.2-tests-nixenv-venv
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
