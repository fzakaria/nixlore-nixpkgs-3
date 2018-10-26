From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mysql-connector: 8.0.12 -> 8.0.13
Date: Fri, 26 Oct 2018 15:45:23 +0000
Message-ID: <49160.c433452875@nixpkgs.nixlore.dev>
In-Reply-To: <49160@nixpkgs.nixlore.dev>
References: <49160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49160#issuecomment-433452875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49160&attempt_id=6ac42117-3969-4504-913c-5b8ca3f96775)

Attempted: python36Packages.mysql-connector

Partial log (click to expand)
```
Requirement already satisfied: six>=1.9 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from protobuf>=3.0.0->mysql-connector-python==8.0.13) (1.11.0)
Requirement already satisfied: setuptools in /nix/store/lzlwmzcg98hrvr1ri721sbm2jisir07l-python3.6-bootstrapped-pip-18.1/lib/python3.6/site-packages (from protobuf>=3.0.0->mysql-connector-python==8.0.13) (40.4.3)
Installing collected packages: mysql-connector-python
Successfully installed mysql-connector-python-8.0.13
/private/tmp/nix-build-python3.6-mysql-connector-8.0.13.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0zgg148dp3fb7r37kyxf3s9hf0qdy5j3-python3.6-mysql-connector-8.0.13/lib
patching script interpreter paths in /nix/store/0zgg148dp3fb7r37kyxf3s9hf0qdy5j3-python3.6-mysql-connector-8.0.13
/nix/store/0zgg148dp3fb7r37kyxf3s9hf0qdy5j3-python3.6-mysql-connector-8.0.13
```
