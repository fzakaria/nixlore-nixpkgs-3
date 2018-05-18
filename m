From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: disable parallelBuilding to avoid non-deterministic failure
Date: Fri, 18 May 2018 14:48:53 +0000
Message-ID: <40717.c390231304@nixpkgs.nixlore.dev>
In-Reply-To: <40717@nixpkgs.nixlore.dev>
References: <40717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40717#issuecomment-390231304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40717&attempt_id=0c7d13e8-3cdf-4286-bbfe-d4656440e490)

Attempted: inkscape

Partial log (click to expand)
```
  CXX      sp-conn-end.o
  CXX      sp-conn-end-pair.o
  CXX      sp-cursor.o
  CXX      sp-defs.o
  CXX      sp-desc.o
  CXX      sp-ellipse.o
  CXX      sp-factory.o
  CXX      sp-filter.o
building of '/nix/store/i27ss0gn3h9jmhapxk5676jpqk8whl8z-inkscape-0.92.3.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/i27ss0gn3h9jmhapxk5676jpqk8whl8z-inkscape-0.92.3.drv' failed
```
