From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.jug: 1.6.7 -> 1.6.8
Date: Mon, 05 Aug 2019 17:56:52 +0000
Message-ID: <66078.r270917526@nixpkgs.nixlore.dev>
In-Reply-To: <66078@nixpkgs.nixlore.dev>
References: <66078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66078#pullrequestreview-270917526
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2 versions fails :(
```
File "/nix/store/aq763jkxb58nvhsxfk48351fk7yk69xg-python2.7-numpy-1.16.4/lib/python2.7/site-packages/numpy/compat/py3k.py", line 237, in os_fspath
      "not " + path_type.__name__)
  TypeError: expected str, bytes or os.PathLike object, not compress_stream

  ----------------------------------------------------------------------
  Ran 107 tests in 3.250s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=107 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=107 errors=1 failures=0>
cannot build derivation '/nix/store/6gxsglnhfzymlhx3azny6wrrakgzlkb9-env.drv': 1 dependencies couldn't be built
```
