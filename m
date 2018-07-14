From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 14:14:34 +0000
Message-ID: <42807.c405026267@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405026267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=bba970bf-b543-4a64-aba5-677940b39a11)

Attempted: python2.pkgs.graphviz, python3.pkgs.graphviz

Partial log (click to expand)
```
no previously-included directories found matching 'docs/_build'
writing manifest file 'graphviz.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/xw0qcw5k80jjzpf72pwficx825garipl-python2.7-graphviz-0.8.1
/nix/store/ncaw9blkc78fwqppbchfk8g641xxmn6w-python3.6-graphviz-0.8.1
```
