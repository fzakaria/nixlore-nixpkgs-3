From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxopt: temporarily disable tests
Date: Sun, 15 Jul 2018 09:46:57 +0000
Message-ID: <43564.c405079619@nixpkgs.nixlore.dev>
In-Reply-To: <43564@nixpkgs.nixlore.dev>
References: <43564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43564#issuecomment-405079619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43564&attempt_id=cfc5ba42-3cd2-4fb2-a185-18d6e49dc747)

Attempted: python2Packages.cvxopt, python3Packages.cvxopt

Partial log (click to expand)
```
Processing ./cvxopt-1.2.0-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: cvxopt
Successfully installed cvxopt-1.2.0
/private/tmp/nix-build-python3.6-cvxopt-1.2.0.drv-0/cvxopt-1.2.0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi3gn0c4mazj6jb9jvsklwf9ja5am9cm-python3.6-cvxopt-1.2.0/lib
patching script interpreter paths in /nix/store/bi3gn0c4mazj6jb9jvsklwf9ja5am9cm-python3.6-cvxopt-1.2.0
/nix/store/x10pzmvmgwvvmnj2hjzzwa30dpqqnm5x-python2.7-cvxopt-1.2.0
/nix/store/bi3gn0c4mazj6jb9jvsklwf9ja5am9cm-python3.6-cvxopt-1.2.0
```
