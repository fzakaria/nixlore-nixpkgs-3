From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.av: 0.4.1 -> 0.5.3
Date: Fri, 12 Oct 2018 07:57:35 +0000
Message-ID: <48079.c429239256@nixpkgs.nixlore.dev>
In-Reply-To: <48079@nixpkgs.nixlore.dev>
References: <48079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48079#issuecomment-429239256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48079&attempt_id=47331b84-2212-48de-8d78-a5fa04c213d5)

Attempted: pythonPackages.av

Partial log (click to expand)
```
  The script pyav is installed in '/nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed av-0.5.3
/private/tmp/nix-build-python2.7-av-0.5.3.drv-0/av-0.5.3
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3/lib  /nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3/bin
patching script interpreter paths in /nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3
wrapping `/nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3/bin/pyav'...
/nix/store/6dgm795yh4y40kyyjzn0lhyi6k2yaa0g-python2.7-av-0.5.3
```
