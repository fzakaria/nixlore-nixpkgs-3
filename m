From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: 3.6.4 -> 3.6.5
Date: Fri, 30 Mar 2018 06:44:30 +0000
Message-ID: <38108.c377459109@nixpkgs.nixlore.dev>
In-Reply-To: <38108@nixpkgs.nixlore.dev>
References: <38108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38108#issuecomment-377459109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38108&attempt_id=5c44614d-88e4-438d-800e-9bcd797df9a9)

Attempted: python3

Partial log (click to expand)
```
/nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/lib/python3.6/test/test_support.py
post-installation fixup
gzipping man pages under /nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/share/man/
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/lib  /nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/bin
patching script interpreter paths in /nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5
/nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
/nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/lib/python3.6/config-3.6m-darwin/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
/nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5/lib/python3.6/config-3.6m-darwin/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
/nix/store/5hgbr5nkap9aj41fc5y8gpccxlvjp2q0-python3-3.6.5
```
