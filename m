From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 01:16:00 +0000
Message-ID: <37196.c374809440@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374809440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=fdd25e01-6f1d-42f6-96d2-ea17c3a9850b)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
    self.module)
  File "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
    module = __import__('.'.join(parts_copy))
  File "/private/tmp/nix-build-python2.7-pyarrow-0.8.0.drv-0/apache-arrow-0.8.0/python/pyarrow/__init__.py", line 32, in <module>
    from pyarrow.lib import cpu_count, set_cpu_count
ImportError: No module named lib
builder for '/nix/store/0655i0nx3kaqx5jq94c61cxir2whk28g-python2.7-pyarrow-0.8.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/0655i0nx3kaqx5jq94c61cxir2whk28g-python2.7-pyarrow-0.8.0.drv' failed
```
