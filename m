From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: Unify with pythonPackages.pybind11
Date: Fri, 29 Nov 2019 05:36:42 +0000
Message-ID: <74302.r324528858@nixpkgs.nixlore.dev>
In-Reply-To: <74302@nixpkgs.nixlore.dev>
References: <74302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74302#pullrequestreview-324528858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

sasview was broken on master, needs some love. But that can be done outside of this PR
```
[35 built (1 failed), 566 copied (3337.4 MiB), 887.6 MiB DL]
error: build of '/nix/store/di8k6m09y5hka6waw4fg5d1qf1kqbnsj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74302
1 package failed to build:
sasview

33 package were built:
ocrmypdf pybind11 pybitmessage python27Packages.fasttext python27Packages.fipy python27Packages.loo-py python27Packages.pyamg python27Packages.pyfma python27Packages.pyopencl python27Packages.reikna python27Packages.sasmodels python37Packages.accupy python37Packages.fasttext python37Packages.fipy python37Packages.loo-py python37Packages.pikepdf python37Packages.pyamg python37Packages.pybind11 python37Packages.pyfma python37Packages.pyopencl python37Packages.reikna python37Packages.sasmodels python38Packages.accupy python38Packages.fasttext python38Packages.fipy python38Packages.loo-py python38Packages.pikepdf python38Packages.pyamg python38Packages.pybind11 python38Packages.pyfma python38Packages.pyopencl python38Packages.reikna python38Packages.sasmodels
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
