From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update my pkgs
Date: Sun, 15 May 2016 11:55:18 +0000
Message-ID: <15475.c219281502@nixpkgs.nixlore.dev>
In-Reply-To: <15475@nixpkgs.nixlore.dev>
References: <15475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15475#issuecomment-219281502
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
======================================================================
ERROR: test_non_ascii (dulwich.tests.test_refs.DiskRefsContainerTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-dulwich-0.13.0.drv-0/dulwich-0.13.0/dulwich/tests/test_refs.py", line 443, in test_non_ascii
    encoded_ref = u'refs/tags/schön'.encode(sys.getfilesystemencoding())
UnicodeEncodeError: 'ascii' codec can't encode character u'\xf6' in position 13: ordinal not in range(128)

----------------------------------------------------------------------
Ran 1062 tests in 64.837s

FAILED (errors=1, skipped=13)
builder for ‘/nix/store/vjw5iijhy9zhzci26vbk5c6msimd7wla-python2.7-dulwich-0.13.0.drv’ failed with exit code 1
error: build of ‘/nix/store/vjw5iijhy9zhzci26vbk5c6msimd7wla-python2.7-dulwich-0.13.0.drv’ failed
```
