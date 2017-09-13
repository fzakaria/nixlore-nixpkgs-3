From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 09:34:27 +0000
Message-ID: <29301.c329113405@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329113405
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/cd286d4d28883ee676815d6f5465432009f66dd4.tar.gz -A python35.pkgs.pytest_32
unpacking ‘https://github.com/NixOS/nixpkgs/archive/cd286d4d28883ee676815d6f5465432009f66dd4.tar.gz’...
/nix/store/kkq8ycn3s46ns6r7npd3yxl43kcdh2i2-python3.5-pytest-3.2.1
```
and confirm whether the output matches.
