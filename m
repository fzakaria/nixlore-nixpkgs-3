From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedpkg: fix build
Date: Fri, 20 Sep 2019 05:24:02 +0000
Message-ID: <69128.c533410452@nixpkgs.nixlore.dev>
In-Reply-To: <69128@nixpkgs.nixlore.dev>
References: <69128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69128#issuecomment-533410452
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on darwin.

```
/nix/store/g2rm01l9fj099cbwhyd015izvvyi4v45-setuptools-check-hook/nix-support/setup-hook: line 4: 38426 Illegal instruction: 4  /nix/store/1i6rasgqkrbmjm6w9vdzsrq8v3w883hw-python-2.7.16/bin/python2.7 nix_run_setup test
```
