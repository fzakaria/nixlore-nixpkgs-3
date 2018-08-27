From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 27 Aug 2018 11:13:49 +0000
Message-ID: <45670.c416193593@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-416193593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=a84cfadf-0fc7-4774-9308-76538e99a63f)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/iddclpp6ck5g825in0dh30kavj2ddmrc-kubernetes-1.11.2-man
checking for references to /build in /nix/store/iddclpp6ck5g825in0dh30kavj2ddmrc-kubernetes-1.11.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7vzyfsgpw4yjkr53lp9bcyz97s0p2s2f-kubernetes-1.11.2-pause
shrinking /nix/store/7vzyfsgpw4yjkr53lp9bcyz97s0p2s2f-kubernetes-1.11.2-pause/bin/pause
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vzyfsgpw4yjkr53lp9bcyz97s0p2s2f-kubernetes-1.11.2-pause/bin
patching script interpreter paths in /nix/store/7vzyfsgpw4yjkr53lp9bcyz97s0p2s2f-kubernetes-1.11.2-pause
checking for references to /build in /nix/store/7vzyfsgpw4yjkr53lp9bcyz97s0p2s2f-kubernetes-1.11.2-pause...
/nix/store/jsrwkfbcaqgy7l0njixm00xv5n7mcxb2-kubernetes-1.11.2
```
