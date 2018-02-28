From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Wed, 28 Feb 2018 00:03:16 +0000
Message-ID: <35380.c369071906@nixpkgs.nixlore.dev>
In-Reply-To: <35380@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#issuecomment-369071906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35380&attempt_id=ccfa36c9-8afb-4888-85ed-dc31ca24ffb9)

Partial log (click to expand)
```
Successfully installed awsebcli-3.12.3
/tmp/nix-build-awsebcli-3.12.3.drv-0/awsebcli-3.12.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3/lib  /nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3/bin 
patching script interpreter paths in /nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3
checking for references to /tmp/nix-build-awsebcli-3.12.3.drv-0 in /nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3...
wrapping `/nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3/bin/ebp'...
wrapping `/nix/store/r2q0apj9vp6qmlnr9aw797yf2axvqmm3-awsebcli-3.12.3/bin/eb'...
```
