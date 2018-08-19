From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cozy
Date: Sun, 19 Aug 2018 06:32:07 +0000
Message-ID: <43437.c414107015@nixpkgs.nixlore.dev>
In-Reply-To: <43437@nixpkgs.nixlore.dev>
References: <43437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43437#issuecomment-414107015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43437&attempt_id=7dc64103-5178-465e-a6df-770a2f8c961d)

Attempted: python.pkgs.dictionaries, python3.pkgs.dictionaries, python.pkgs.python-igraph, python3.pkgs.python-igraph

Partial log (click to expand)
```
Library path: /nix/store/lb73dadw1m9jph338yx83dqkh21kx07f-igraph/lib
Runtime library path:
Linked dynamic libraries: igraph
Linked static libraries:
Extra compiler options:
Extra linker options:
/nix/store/wzhv4s245r0v2gmqz3nk6gyx4r23csyv-python2.7-dictionaries-0.0.1
/nix/store/ivf2n0kid3prsh35xkbv8jxqgg6jrd75-python3.6-dictionaries-0.0.1
/nix/store/8gml0h36fjp82ij4frzi928p4yxmv6lh-python2.7-python-igraph-0.7.1.post6
/nix/store/fg0iz5wij3dsxiks8bshqdzlyzrq47zp-python3.6-python-igraph-0.7.1.post6
```
