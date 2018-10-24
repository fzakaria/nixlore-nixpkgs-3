From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Wed, 24 Oct 2018 22:25:44 +0000
Message-ID: <49055.c432849534@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-432849534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=197b3f0b-85c6-44d5-be4e-bf1a680bcba4)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
# destroy io
# destroy os
# destroy re
# destroy _stat
# destroy ntpath
# destroy posixpath
# destroy posix
# destroy _frozen_importlib
builder for '/nix/store/a15z0g03dwyk8idwpqwrb0vsiy7lz1ks-python3.6-pyarrow-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/a15z0g03dwyk8idwpqwrb0vsiy7lz1ks-python3.6-pyarrow-0.9.0.drv' failed
```
