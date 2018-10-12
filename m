From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.av: 0.4.1 -> 0.5.3
Date: Fri, 12 Oct 2018 07:58:45 +0000
Message-ID: <48079.c429239591@nixpkgs.nixlore.dev>
In-Reply-To: <48079@nixpkgs.nixlore.dev>
References: <48079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48079#issuecomment-429239591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48079&attempt_id=69c94f2e-781c-464a-aae0-fd60d30a5dc9)

Attempted: pythonPackages.av

Partial log (click to expand)
```
shrinking /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/lib/python2.7/site-packages/av/packet.so
shrinking /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/lib/python2.7/site-packages/av/plane.so
shrinking /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/lib/python2.7/site-packages/av/stream.so
shrinking /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/lib/python2.7/site-packages/av/utils.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/lib  /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/bin
patching script interpreter paths in /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3
checking for references to /build in /nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3...
wrapping `/nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3/bin/pyav'...
/nix/store/xip48gaqvhnls62dvc4m7zh0w6fa355c-python2.7-av-0.5.3
```
