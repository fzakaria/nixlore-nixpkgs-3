From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:21:46 +0000
Message-ID: <46488.c420047257@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420047257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=9b9f45af-fd4c-4dcf-8a4f-29bc182d22f0)

Attempted: python27Packages.readme_renderer, python36Packages.readme_renderer

Partial log (click to expand)
```
collected 61 items / 1 deselected

tests/test_integration_distutils.py ......                               [ 10%]
tests/test_markdown.py .......................................           [ 75%]
tests/test_rst.py ..............                                         [ 98%]
tests/test_txt.py .                                                      [100%]

=================== 60 passed, 1 deselected in 4.65 seconds ====================
/nix/store/3gwhrb9wyll2sn0wlqdwnlp7lx7ia8y5-python2.7-readme_renderer-21.0
/nix/store/c6ra6l73dy0q0wipim1kzf028xbr699z-python3.6-readme_renderer-21.0
```
