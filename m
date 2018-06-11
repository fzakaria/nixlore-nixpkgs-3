From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 14:54:03 +0000
Message-ID: <41843.c396272297@nixpkgs.nixlore.dev>
In-Reply-To: <41843@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#issuecomment-396272297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41843&attempt_id=ace3660b-70e0-4fff-b809-844a1c3d7f4e)

Attempted: python3Packages.click

Partial log (click to expand)
```
Installing collected packages: click
Successfully installed click-6.7
/build/click-6.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fg0qf9s0s7qq7iap83qpbv1bapdw1xj2-python3.6-click-6.7
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fg0qf9s0s7qq7iap83qpbv1bapdw1xj2-python3.6-click-6.7/lib
patching script interpreter paths in /nix/store/fg0qf9s0s7qq7iap83qpbv1bapdw1xj2-python3.6-click-6.7
checking for references to /build in /nix/store/fg0qf9s0s7qq7iap83qpbv1bapdw1xj2-python3.6-click-6.7...
/nix/store/fg0qf9s0s7qq7iap83qpbv1bapdw1xj2-python3.6-click-6.7
```
