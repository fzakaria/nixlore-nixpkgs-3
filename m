From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.face_recognition: 1.2.1 -> 1.2.2
Date: Tue, 03 Apr 2018 11:18:22 +0000
Message-ID: <38361.c378215229@nixpkgs.nixlore.dev>
In-Reply-To: <38361@nixpkgs.nixlore.dev>
References: <38361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38361#issuecomment-378215229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like https://github.com/davisking/dlib/commit/14cbb804a9a69ba5ea928519f01c6c2875da2050 is causing this. However, I don't get a segfault but
```
  tools/python/test/test_svm_c_trainer.py ....../nix/store/6kz2vbh98s2r1pfshidkzhiy2s2qdw0a-stdenv-linux/setup: line 1223:  2914 Aborted                 /nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python3.6m nix_run_setup test
```
