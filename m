From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinc: fix darwin build
Date: Wed, 05 Sep 2018 14:00:45 +0000
Message-ID: <46092.c418741813@nixpkgs.nixlore.dev>
In-Reply-To: <46092@nixpkgs.nixlore.dev>
References: <46092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46092#issuecomment-418741813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46092&attempt_id=adb71844-2b30-44ed-82f1-607302f0198d)

Attempted: python36Packages.thinc, python27Packages.thinc

Partial log (click to expand)
```
Requirement already satisfied: coverage>=4.0 in /nix/store/cs1vfk8fmxbx98bapb9vvrp45wpkrgmh-python3.6-coverage-4.5.1/lib/python3.6/site-packages (from hypothesis>=2->thinc==6.11.2) (4.5.1)
Installing collected packages: thinc
Successfully installed thinc-6.11.2
/private/tmp/nix-build-python3.6-thinc-6.11.2.drv-0/thinc-6.11.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zby9r9rxy7d01d62v2pysmhn33032abb-python3.6-thinc-6.11.2/lib
patching script interpreter paths in /nix/store/zby9r9rxy7d01d62v2pysmhn33032abb-python3.6-thinc-6.11.2
/nix/store/zby9r9rxy7d01d62v2pysmhn33032abb-python3.6-thinc-6.11.2
/nix/store/8nj0vx3hv6fqaggg1nsccj2g8ab3zvsz-python2.7-thinc-6.11.2
```
