From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Sat, 15 Sep 2018 21:22:32 +0000
Message-ID: <46668.c421636988@nixpkgs.nixlore.dev>
In-Reply-To: <46668@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#issuecomment-421636988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46668&attempt_id=768f5d88-ac54-49bc-aa4a-e4511bdaf644)

Attempted: doitlive, python27Packages.click-completion, python27Packages.click-didyoumean, python27Packages.shellingham, python36Packages.click-completion, python36Packages.click-didyoumean, python36Packages.shellingham

Partial log (click to expand)
```
  The script doitlive is installed in '/nix/store/qxpp3nhrwr4r1387k964wpacp7406kjn-doitlive-4.0.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed doitlive-4.0.1
/private/tmp/nix-build-doitlive-4.0.1.drv-0/doitlive-4.0.1
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxpp3nhrwr4r1387k964wpacp7406kjn-doitlive-4.0.1/lib  /nix/store/qxpp3nhrwr4r1387k964wpacp7406kjn-doitlive-4.0.1/bin
patching script interpreter paths in /nix/store/qxpp3nhrwr4r1387k964wpacp7406kjn-doitlive-4.0.1
wrapping `/nix/store/qxpp3nhrwr4r1387k964wpacp7406kjn-doitlive-4.0.1/bin/doitlive'...
error: build of '/nix/store/qkp5jg2648hawfncij7rgqh29l7vclzl-python2.7-click-completion-0.4.1.drv' failed
```
