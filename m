From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: Unify with pythonPackages.pybind11
Date: Wed, 27 Nov 2019 03:03:21 +0000
Message-ID: <74302.r323405501@nixpkgs.nixlore.dev>
In-Reply-To: <74302@nixpkgs.nixlore.dev>
References: <74302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74302#pullrequestreview-323405501
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

python packages aren't able to discover it through pip

```
[4 built (11 failed), 89 copied (1218.4 MiB), 417.4 MiB DL]
error: build of '/nix/store/dsmkqa55zadlzvvssair3k5d9lsahlsf-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74302
32 package failed to build:
ocrmypdf pybind11 pybitmessage python27Packages.fasttext python27Packages.fipy python27Packages.loo-py python27Packages.pyamg python27Packages.pyfma python27Packages.pyopencl python27Packages.reikna python27Packages.sasmodels python37Packages.accupy python37Packages.fasttext python37Packages.fipy python37Packages.loo-py python37Packages.pikepdf python37Packages.pyamg python37Packages.pyfma python37Packages.pyopencl python37Packages.reikna python37Packages.sasmodels python38Packages.accupy python38Packages.fasttext python38Packages.fipy python38Packages.loo-py python38Packages.pikepdf python38Packages.pyamg python38Packages.pyfma python38Packages.pyopencl python38Packages.reikna python38Packages.sasmodels sasview

2 package were built:
python37Packages.pybind11 python38Packages.pybind11
```
