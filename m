From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.5.25 -> 0.6.0.4
Date: Wed, 24 Oct 2018 11:25:06 +0000
Message-ID: <48993.c432617806@nixpkgs.nixlore.dev>
In-Reply-To: <48993@nixpkgs.nixlore.dev>
References: <48993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48993#issuecomment-432617806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48993&attempt_id=696c3a89-dcba-4aa5-aa4d-3bf3d082e88c)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed Nuitka-0.6.0.4
/private/tmp/nix-build-python3.6-Nuitka-0.6.0.4.drv-0/Nuitka-0.6.0.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4/lib  /nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4/bin
patching script interpreter paths in /nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4
wrapping `/nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4/bin/nuitka3'...
wrapping `/nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4/bin/nuitka3-run'...
/nix/store/5sxv02h3c7sx1ba66wfcw941bcin0rl9-python3.6-Nuitka-0.6.0.4
```
