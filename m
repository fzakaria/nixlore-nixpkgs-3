From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Catboost
Date: Fri, 29 Nov 2019 00:59:25 +0000
Message-ID: <74395.c559627259@nixpkgs.nixlore.dev>
In-Reply-To: <74395@nixpkgs.nixlore.dev>
References: <74395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74395#issuecomment-559627259
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing to build on nix, although the file clearly exists.

```
> ../../../ya make -r -DUSE_ARCADIA_PYTHON=no -DOS_SDK=local -DPYTHON_CONFIG=/nix/store/50j6awa5glyq1ssr9d2a8cqhym1lqlv3-user-packages/bin/python3.7-config
Downloading https://storage.mds.yandex.net/get-devtools-opensource/471749/ada0499bbcb40c08b739da8259d73011 [..] OK
Downloading https://storage.mds.yandex.net/get-devtools-opensource/471749/1227700075 [.....................................................................] OK
ERROR: [Errno 2] No such file or directory: '/home/pash/.ya/tools/caca278aee_d/ya-bin'
```
