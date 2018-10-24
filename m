From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.yamllint: 1.11.1 -> 1.12.1
Date: Wed, 24 Oct 2018 06:37:00 +0000
Message-ID: <48956.c432531123@nixpkgs.nixlore.dev>
In-Reply-To: <48956@nixpkgs.nixlore.dev>
References: <48956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48956#issuecomment-432531123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48956&attempt_id=a14a6f57-9c56-43cc-8ccb-c01674c9f873)

Attempted: python36Packages.yamllint

Partial log (click to expand)
```
  The script yamllint is installed in '/nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed yamllint-1.12.1
/private/tmp/nix-build-python3.6-yamllint-1.12.1.drv-0/yamllint-1.12.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1/lib  /nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1/bin
patching script interpreter paths in /nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1
wrapping `/nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1/bin/yamllint'...
/nix/store/wslkdw9a2kf82p6n9nmzj76yvy2a1xig-python3.6-yamllint-1.12.1
```
