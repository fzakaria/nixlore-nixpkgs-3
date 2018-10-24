From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 21.0 -> 22.0
Date: Wed, 24 Oct 2018 07:32:24 +0000
Message-ID: <48966.c432545287@nixpkgs.nixlore.dev>
In-Reply-To: <48966@nixpkgs.nixlore.dev>
References: <48966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48966#issuecomment-432545287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48966&attempt_id=f1d7e845-c3be-4d97-9571-9fbd84cf3faf)

Attempted: python36Packages.readme_renderer

Partial log (click to expand)
```
collected 65 items / 1 deselected

tests/test_integration_distutils.py ......                               [  9%]
tests/test_markdown.py .........................................         [ 73%]
tests/test_rst.py ................                                       [ 98%]
tests/test_txt.py .                                                      [100%]

=================== 64 passed, 1 deselected in 1.75 seconds ====================
pytestcachePhase
/nix/store/m2syjvgd1c99f6h6chmvfh2dy91nz9xs-python3.6-readme_renderer-22.0
```
