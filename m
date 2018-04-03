From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:21:40 +0000
Message-ID: <37784.c378168754@nixpkgs.nixlore.dev>
In-Reply-To: <37784@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#issuecomment-378168754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37784&attempt_id=a9cdaaa0-b402-452e-b744-04bc842fff40)

Attempted: python3.pkgs.wordfreq, python3.pkgs.langcodes, python2.pkgs.mecab-python3, python3.pkgs.mecab-python3, python2.pkgs.marisa-trie, python3.pkgs.marisa-trie

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.wordfreq

Partial log (click to expand)
```
writing manifest file 'mecab_python3.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/_MeCab.cpython-36m-aarch64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
cannot build derivation '/nix/store/vnjrbmk6zkxgck2d2p85q9l4vnqjvpwz-python3.6-wordfreq-2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0hdq6pv5gihb02yq49hm0v64ri2xkh5y-python3.6-marisa-trie-0.7.4.drv', '/nix/store/bxgif1ihrmk15mfianiw26yc290sv0qz-python3.6-langcodes-1.4.1.drv', '/nix/store/vnjrbmk6zkxgck2d2p85q9l4vnqjvpwz-python3.6-wordfreq-2.0.drv', '/nix/store/wwilj8w8r96sfzrfpdkmvxxjya5m0h80-python2.7-marisa-trie-0.7.4.drv' failed
```
