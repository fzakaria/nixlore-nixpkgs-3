From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport breakpointHook [18.09]
Date: Fri, 26 Oct 2018 10:30:16 +0000
Message-ID: <49099.c433364224@nixpkgs.nixlore.dev>
In-Reply-To: <49099@nixpkgs.nixlore.dev>
References: <49099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49099#issuecomment-433364224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49099&attempt_id=558e8366-6861-4b56-ac41-f248990549de)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0
shrinking /nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0/bin/cntr
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0/bin
patching script interpreter paths in /nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0
checking for references to /build in /nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0...
/nix/store/0m0w3s7a0da17qz206rlvs4k3pa58acd-hook
/nix/store/8qglbfh1yd4ny25q60nazzkxrqd4xkzn-cntr-1.2.0
```
