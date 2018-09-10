From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:21:23 +0000
Message-ID: <46488.c420047149@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420047149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=5c89a895-3c39-456f-94f8-cab0164eeff4)

Attempted: python27Packages.readme_renderer, python36Packages.readme_renderer

Partial log (click to expand)
```
tests/test_txt.py .                                                      [100%]

=================== 60 passed, 1 deselected in 0.95 seconds ====================
tests/test_markdown.py .......................................           [ 75%]
tests/test_rst.py ..............                                         [ 98%]
tests/test_txt.py .                                                      [100%]

=================== 60 passed, 1 deselected in 0.90 seconds ====================
/nix/store/95arps45bmqjzzw752pvgy213h4jzifj-python2.7-readme_renderer-21.0
/nix/store/4mmdxip8s6crsx2r8i1w5dqydcjb2l4k-python3.6-readme_renderer-21.0
```
