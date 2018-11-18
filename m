From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 22.0 -> 24.0
Date: Sun, 18 Nov 2018 16:35:03 +0000
Message-ID: <50606.c439706033@nixpkgs.nixlore.dev>
In-Reply-To: <50606@nixpkgs.nixlore.dev>
References: <50606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50606#issuecomment-439706033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50606&attempt_id=1c86dd7f-704f-496a-9f99-2b4c2f489e20)

Attempted: python36Packages.readme_renderer

Partial log (click to expand)
```

tests/test_integration_distutils.py ......                               [  9%]
tests/test_markdown.py .........................................         [ 71%]
tests/test_noextra.py ss                                                 [ 74%]
tests/test_rst.py ................                                       [ 98%]
tests/test_txt.py .                                                      [100%]

============== 64 passed, 2 skipped, 1 deselected in 1.93 seconds ==============
pytestcachePhase
/nix/store/yk2dwq3w5vc0m2llb25cx73whyv86xwk-python3.6-readme_renderer-24.0
```
