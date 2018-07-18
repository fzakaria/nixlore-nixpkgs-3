From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.llvmlite: fix build
Date: Wed, 18 Jul 2018 20:31:19 +0000
Message-ID: <43766.c406064379@nixpkgs.nixlore.dev>
In-Reply-To: <43766@nixpkgs.nixlore.dev>
References: <43766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43766#issuecomment-406064379
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` seems to be fine:

```
Result in /tmp/nox-review-6w4m212c
total 16
lrwxrwxrwx 1 ma27 users 69 Jul 18 22:07 result -> /nix/store/x4sgvgh5xzf2fqqhvyzgc292256x8fzh-python3.6-llvmlite-0.23.2
lrwxrwxrwx 1 ma27 users 69 Jul 18 22:07 result-2 -> /nix/store/2pa6hblg38gg9l5v1vsh6h0mypsrcdxx-python2.7-llvmlite-0.23.2
lrwxrwxrwx 1 ma27 users 66 Jul 18 22:07 result-3 -> /nix/store/ia8l4pczyczhcppngl5jdvx5vn1a30v6-python3.6-numba-0.38.1
lrwxrwxrwx 1 ma27 users 66 Jul 18 22:07 result-4 -> /nix/store/za6hfxxj2wmwcpfs49is6ml74ns4lcmv-python2.7-numba-0.38.1
```
