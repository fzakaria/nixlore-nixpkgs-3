From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 15:48:48 +0000
Message-ID: <43972.c406876520@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406876520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=edf4f671-43a2-4c45-84ef-499d21210a4c)

Attempted: pipenv, python

Partial log (click to expand)
```
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 1879 passed, 90 skipped, 4 xfailed, 202 warnings in 1031.82 seconds ======
cannot build derivation '/nix/store/w3iyim0md2hl8qbwbwnzd9mk9654axp7-python3.6-cryptography-2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r6fwg14gwj0arz7dci3izah1c9zm415r-python3.6-pyOpenSSL-18.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pn7xij83g9c8mgr61ml5d3jd6q43lmx5-python3.6-urllib3-1.23.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8v8wfpmyw75w6x4axxpvx3lchihww2cr-python3.6-requests-2.19.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k0nwavbycn4426h6873fvp3aib5slyd3-pipenv-2018.7.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/k0nwavbycn4426h6873fvp3aib5slyd3-pipenv-2018.7.1.drv' failed
```
