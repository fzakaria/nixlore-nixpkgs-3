From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 20:56:17 +0000
Message-ID: <39369.c383720018@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383720018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=13222cc5-141c-4c11-974a-f5c62863aacc)

Attempted: gpgme

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/8ymxi6i81sajfxzqva190940ha8a8rkl-gpgme-1.11.1/lib': Directory not empty
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ymxi6i81sajfxzqva190940ha8a8rkl-gpgme-1.11.1/lib
patching script interpreter paths in /nix/store/8ymxi6i81sajfxzqva190940ha8a8rkl-gpgme-1.11.1
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/axp28wmmskg4dx7avdxl2brkbs5f2ck2-gpgme-1.11.1-dev/lib  /nix/store/axp28wmmskg4dx7avdxl2brkbs5f2ck2-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/axp28wmmskg4dx7avdxl2brkbs5f2ck2-gpgme-1.11.1-dev
/nix/store/axp28wmmskg4dx7avdxl2brkbs5f2ck2-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/84dd0h6ckxq7l9c0w105yhxfb2mlglnz-gpgme-1.11.1-info
```
