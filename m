From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python wheel: init at 0.26.0 (WIP)
Date: Thu, 10 Dec 2015 10:41:50 +0000
Message-ID: <11595.c163574655@nixpkgs.nixlore.dev>
In-Reply-To: <11595@nixpkgs.nixlore.dev>
References: <11595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11595#issuecomment-163574655
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, when building the package it is actually able to download from PyPI:

```
Searching for functools32
Reading https://pypi.python.org/simple/functools32/
Best match: functools32 3.2.3.post2
Downloading https://pypi.python.org/packages/source/f/functools32/functools32-3.2.3-2.zip#md5=d55232eb132ec779e6893c902a0bc5ad
Processing functools32-3.2.3-2.zip
```

I will add the packages to the inputs, but still, it should fail downloading them. @domenkozar
