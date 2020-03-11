From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Wed, 11 Mar 2020 04:37:48 +0000
Message-ID: <69454.c597440195@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-597440195
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Merge conflict resolved. Retested for cpu, cpu-mkl, and cuda-mkl on Linux.

This is ready for review.

```
In [1]: from tensorflow.python.framework.test_util import IsMklEnabled
In [2]: IsMklEnabled()
Out[2]: True
```
