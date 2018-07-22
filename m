From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 16:59:14 +0000
Message-ID: <43972.c406881457@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406881457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=758a01ba-6204-4f23-bdcc-40afa41ea966)

Attempted: pipenv, python

Partial log (click to expand)
```
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 1869 passed, 100 skipped, 4 xfailed, 201 warnings in 983.47 seconds ======
cannot build derivation '/nix/store/2vcgx24mp5wndwbkr5sx7f362b80zyf1-python3.6-cryptography-2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6pf26qf7r6nqj72zsmk40kh6sag6bb8g-python3.6-pyOpenSSL-18.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rfcyvsx8a4gmnp0gc76jhkcxp3w0n0lx-python3.6-urllib3-1.23.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/amb8aggi3c1622rahwkvcn33lpjbmw60-python3.6-requests-2.19.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0mn58l7wyv8f0a4h53h3czpjpxagy66w-pipenv-2018.7.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/0mn58l7wyv8f0a4h53h3czpjpxagy66w-pipenv-2018.7.1.drv' failed
```
