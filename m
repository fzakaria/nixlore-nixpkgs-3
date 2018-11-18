From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 22.0 -> 24.0
Date: Sun, 18 Nov 2018 16:34:51 +0000
Message-ID: <50606.c439706017@nixpkgs.nixlore.dev>
In-Reply-To: <50606@nixpkgs.nixlore.dev>
References: <50606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50606#issuecomment-439706017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50606&attempt_id=fefd3f9a-ce0c-480c-b775-44315435b926)

Attempted: python36Packages.readme_renderer

Partial log (click to expand)
```

tests/test_integration_distutils.py ......                               [  9%]
tests/test_markdown.py .........................................         [ 71%]
tests/test_noextra.py ss                                                 [ 74%]
tests/test_rst.py ................                                       [ 98%]
tests/test_txt.py .                                                      [100%]

============== 64 passed, 2 skipped, 1 deselected in 0.92 seconds ==============
pytestcachePhase
/nix/store/98b8ghak9zc84qn1acl26gv4301pmxc8-python3.6-readme_renderer-24.0
```
