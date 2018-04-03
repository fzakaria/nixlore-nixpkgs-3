From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:21:49 +0000
Message-ID: <37784.c378168792@nixpkgs.nixlore.dev>
In-Reply-To: <37784@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#issuecomment-378168792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37784&attempt_id=dc12b27a-c712-4b65-90f8-7b96aa687ce7)

Attempted: python3.pkgs.wordfreq, python3.pkgs.langcodes, python2.pkgs.mecab-python3, python3.pkgs.mecab-python3, python2.pkgs.marisa-trie, python3.pkgs.marisa-trie

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.wordfreq

Partial log (click to expand)
```
-

1
0
.
2
M

cannot build derivation ‘/nix/store/wyjqq931z4yfd6bx5bajc147l0hfc68b-python3.6-wordfreq-2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/l7rm4d50cxs0a7xmm2zly1wz41dhp9fg-python2.7-marisa-trie-0.7.4.drv’, ‘/nix/store/rqfsbiqlv0l0rw5hy9a97vz3nswy3q44-python3.6-marisa-trie-0.7.4.drv’, ‘/nix/store/sxfmzhb0l10dxmlys5mz6p5kfmqsmlaf-python3.6-langcodes-1.4.1.drv’, ‘/nix/store/wyjqq931z4yfd6bx5bajc147l0hfc68b-python3.6-wordfreq-2.0.drv’ failed
```
