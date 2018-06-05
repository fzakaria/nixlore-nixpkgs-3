From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Tue, 05 Jun 2018 20:06:34 +0000
Message-ID: <41453.c394842690@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-394842690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41453&attempt_id=532f4bdb-3eb1-4af6-8770-3928f3e6141b)

Attempted: python36Packages.cython

Partial log (click to expand)
```
these paths will be fetched (13.22 MiB download, 69.07 MiB unpacked):
  /nix/store/1lv0f3c2dqzrxsgvyh3hzggk0kd1pf0l-python3.6-Cython-0.28.2
  /nix/store/acxw8n8pijhy9zl2ghhr0ihwk31ry6wq-python3.6-setuptools-39.0.1
  /nix/store/d0az5vfrk5cm65wcvxmfj2hjk613k9ni-xz-5.2.4
  /nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5
copying path '/nix/store/d0az5vfrk5cm65wcvxmfj2hjk613k9ni-xz-5.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/acxw8n8pijhy9zl2ghhr0ihwk31ry6wq-python3.6-setuptools-39.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1lv0f3c2dqzrxsgvyh3hzggk0kd1pf0l-python3.6-Cython-0.28.2' from 'https://cache.nixos.org'...
/nix/store/1lv0f3c2dqzrxsgvyh3hzggk0kd1pf0l-python3.6-Cython-0.28.2
```
