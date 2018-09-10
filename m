From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:21:36 +0000
Message-ID: <46488.c420047195@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420047195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=0894c8b4-ea13-4c11-b413-f0c7836843cb)

Attempted: python27Packages.readme_renderer, python36Packages.readme_renderer

Partial log (click to expand)
```
collected 61 items / 1 deselected

tests/test_integration_distutils.py ......                               [ 10%]
tests/test_markdown.py .......................................           [ 75%]
tests/test_rst.py ..............                                         [ 98%]
tests/test_txt.py .                                                      [100%]

=================== 60 passed, 1 deselected in 1.16 seconds ====================
/nix/store/nkvynms59a1dbji4a15vahas6bj5z1pp-python2.7-readme_renderer-21.0
/nix/store/2777ycs1fyi1zp206fgjjc37w7wy4lcm-python3.6-readme_renderer-21.0
```
