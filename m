From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python.pkgs.irc: 14.2.2 -> 16.4
Date: Mon, 03 Sep 2018 00:30:34 +0000
Message-ID: <45964.c417971406@nixpkgs.nixlore.dev>
In-Reply-To: <45964@nixpkgs.nixlore.dev>
References: <45964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45964#issuecomment-417971406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45964&attempt_id=77899be2-ed94-42d8-aaaf-613ea8f572da)

Attempted: errbot, python27Packages.inflect, python27Packages.irc, python27Packages.jaraco_classes, python27Packages.jaraco_collections, python27Packages.jaraco_itertools

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.ja

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/67dd9azib0jr0g722504nr84ylcq9npy-errbot-5.2.0/lib  /nix/store/67dd9azib0jr0g722504nr84ylcq9npy-errbot-5.2.0/bin
patching script interpreter paths in /nix/store/67dd9azib0jr0g722504nr84ylcq9npy-errbot-5.2.0
wrapping `/nix/store/67dd9azib0jr0g722504nr84ylcq9npy-errbot-5.2.0/bin/errbot'...
/nix/store/67dd9azib0jr0g722504nr84ylcq9npy-errbot-5.2.0
/nix/store/3xw3l83a5hhpqj7vcmmg06d54l1qf4cw-python2.7-inflect-1.0.0
/nix/store/3p3xmk2nwb9814fnzyhlanjidqcg7vyh-python2.7-irc-16.4
/nix/store/fjw5wq98g1nj9kw31pmz2ndxdyg0znvs-python2.7-jaraco.classes-1.5
/nix/store/6bjq2qi50an39ig5c5swmf3c7cpfnsmc-python2.7-jaraco.collections-1.5.3
/nix/store/aa3v536y6f2d7x982fsj3z0a01zkf3gp-python2.7-jaraco.itertools-2.4
```
