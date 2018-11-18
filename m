From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 22.0 -> 24.0
Date: Sun, 18 Nov 2018 16:35:00 +0000
Message-ID: <50606.c439706026@nixpkgs.nixlore.dev>
In-Reply-To: <50606@nixpkgs.nixlore.dev>
References: <50606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50606#issuecomment-439706026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50606&attempt_id=48e97794-c68b-42e3-8095-d1c50cbb7a4a)

Attempted: python36Packages.readme_renderer

Partial log (click to expand)
```

tests/test_integration_distutils.py ......                               [  9%]
tests/test_markdown.py .........................................         [ 71%]
tests/test_noextra.py ss                                                 [ 74%]
tests/test_rst.py ................                                       [ 98%]
tests/test_txt.py .                                                      [100%]

============== 64 passed, 2 skipped, 1 deselected in 0.97 seconds ==============
pytestcachePhase
/nix/store/3awa25s32zldg3knrivmshb40g7gb51j-python3.6-readme_renderer-24.0
```
