From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sat, 22 Dec 2018 05:22:06 +0000
Message-ID: <52635.c449546317@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449546317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Everything works now. I had to disable the tests though the binaries are compiled slighty different when compiling for distribution vs in-tree builds.

```console
pypy3 -c "import sys; print(sys.prefix)"
/nix/store/9za6kr3k9i9fyviycdkrja848qg18qsa-pypy3-6.0.0/share/pypy
```
