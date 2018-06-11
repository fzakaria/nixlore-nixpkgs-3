From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 11 Jun 2018 16:38:34 +0000
Message-ID: <41844.c396306588@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-396306588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41844&attempt_id=2ca08edf-fd30-4ac2-930b-4603727f3dfb)

Attempted: pythonPackages.GitPython, python3Packages.GitPython

Partial log (click to expand)
```
Processing ./GitPython-2.1.9-py2.py3-none-any.whl
Requirement already satisfied: gitdb2>=2.0.0 in /nix/store/h8g4q5xgm82fa87qcmx9rcwph7d3gd8m-python3.6-gitdb2-2.0.3/lib/python3.6/site-packages (from GitPython==2.1.9) (2.0.3)
Requirement already satisfied: smmap2>=2.0.0 in /nix/store/8jf1pgdx1bmxs04mc4scb80wqzk5v8qb-python3.6-smmap2-2.0.3/lib/python3.6/site-packages (from gitdb2>=2.0.0->GitPython==2.1.9) (2.0.3)
Installing collected packages: GitPython
Successfully installed GitPython-2.1.9
/private/tmp/nix-build-python3.6-GitPython-2.1.9.drv-0/GitPython-2.1.9
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzz462lvd48gsgf3qa17vpimjn4y23lp-python3.6-GitPython-2.1.9/lib
patching script interpreter paths in /nix/store/pzz462lvd48gsgf3qa17vpimjn4y23lp-python3.6-GitPython-2.1.9
```
