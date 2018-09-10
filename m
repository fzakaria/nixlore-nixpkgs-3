From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:28:41 +0000
Message-ID: <46488.c420049456@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420049456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=3a887572-7c16-47cb-9153-2e8237781cb9)

Attempted: python27Packages.us, python36Packages.us

Partial log (click to expand)
```
Successfully installed us-1.0.0
wrapping `/nix/store/xhbc1jkgj9gmd9byvk3inpw4pgscffhb-python2.7-us-1.0.0/bin/states'...
/private/tmp/nix-build-python3.6-us-1.0.0.drv-0/us-1.0.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwlzb6g05k3ai8bs4v2abh7fz3whzzma-python3.6-us-1.0.0/lib  /nix/store/mwlzb6g05k3ai8bs4v2abh7fz3whzzma-python3.6-us-1.0.0/bin
patching script interpreter paths in /nix/store/mwlzb6g05k3ai8bs4v2abh7fz3whzzma-python3.6-us-1.0.0
wrapping `/nix/store/mwlzb6g05k3ai8bs4v2abh7fz3whzzma-python3.6-us-1.0.0/bin/states'...
/nix/store/xhbc1jkgj9gmd9byvk3inpw4pgscffhb-python2.7-us-1.0.0
/nix/store/mwlzb6g05k3ai8bs4v2abh7fz3whzzma-python3.6-us-1.0.0
```
