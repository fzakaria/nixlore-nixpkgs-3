From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.7 -> 0.8
Date: Sun, 23 Sep 2018 12:43:22 +0000
Message-ID: <47217.c423813893@nixpkgs.nixlore.dev>
In-Reply-To: <47217@nixpkgs.nixlore.dev>
References: <47217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47217#issuecomment-423813893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47217&attempt_id=afa07433-015d-4226-be7c-cd5ea1efb083)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8
shrinking /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/libexec/iwd
shrinking /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/bin/iwctl
shrinking /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/bin/iwmon
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/lib  /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/libexec  /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8/bin
patching script interpreter paths in /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8
checking for references to /build in /nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8...
/nix/store/zf9gn18yq6p73xk2z3f6n0sqglzvw70p-iwd-0.8
```
