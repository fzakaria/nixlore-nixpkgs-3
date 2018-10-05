From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Fri, 05 Oct 2018 13:51:43 +0000
Message-ID: <47914.c427373102@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427373102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47914&attempt_id=f7f2d082-6128-415d-984e-aabc1300fc5d)

Attempted: python36Packages.black, python36Packages.pyls-black

Partial log (click to expand)
```
            py36=config["py36"],
            pyi=config["pyi"],
>           skip_string_normalization=config["skip_string_normalization"],
        )
E       TypeError: from_configuration() missing 1 required keyword-only argument: 'skip_numeric_underscore_normalization'

/nix/store/jl5yr7gvbdp6nsfq7ydy0l84mxgj1l9n-python3.6-pyls-black-0.2.1/lib/python3.6/site-packages/pyls_black/plugin.py:49: TypeError
====================== 9 failed, 2 passed in 0.90 seconds ======================
builder for '/nix/store/m1g04i49l52dh118fpnnzxw3aa10spbx-python3.6-pyls-black-0.2.1.drv' failed with exit code 1
error: build of '/nix/store/m1g04i49l52dh118fpnnzxw3aa10spbx-python3.6-pyls-black-0.2.1.drv' failed
```
