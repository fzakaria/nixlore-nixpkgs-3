From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpy2: unbreak build
Date: Fri, 13 Apr 2018 12:49:06 +0000
Message-ID: <38814.c381124851@nixpkgs.nixlore.dev>
In-Reply-To: <38814@nixpkgs.nixlore.dev>
References: <38814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38814#issuecomment-381124851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38814&attempt_id=d934c115-ae22-47b5-8ae7-4ab41c870309)

Attempted: python3Packages.rpy2, python2Packages.rpy2

Partial log (click to expand)
```
shrinking /nix/store/mxh9iaigd3m70md71vg2yl6zl73s7vqh-python3.6-rpy2-2.8.2/lib/python3.6/site-packages/rpy2/rinterface/_rinterface.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/1ycq1zbd41yim0gaif3886542inmh4zb-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/rinterface/_rinterface.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ycq1zbd41yim0gaif3886542inmh4zb-python2.7-rpy2-2.8.2/lib 
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxh9iaigd3m70md71vg2yl6zl73s7vqh-python3.6-rpy2-2.8.2/lib 
patching script interpreter paths in /nix/store/1ycq1zbd41yim0gaif3886542inmh4zb-python2.7-rpy2-2.8.2
patching script interpreter paths in /nix/store/mxh9iaigd3m70md71vg2yl6zl73s7vqh-python3.6-rpy2-2.8.2
checking for references to /build in /nix/store/1ycq1zbd41yim0gaif3886542inmh4zb-python2.7-rpy2-2.8.2...
checking for references to /build in /nix/store/mxh9iaigd3m70md71vg2yl6zl73s7vqh-python3.6-rpy2-2.8.2...
```
