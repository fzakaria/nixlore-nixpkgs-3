From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paxctl: Fix darwin and cross and use for linux cross for 18.09
Date: Wed, 26 Sep 2018 19:22:43 +0000
Message-ID: <47399.c424838958@nixpkgs.nixlore.dev>
In-Reply-To: <47399@nixpkgs.nixlore.dev>
References: <47399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47399#issuecomment-424838958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47399&attempt_id=54b514e3-0563-434e-aab2-f63370a8d641)

Attempted: paxctl

Partial log (click to expand)
```
install -D  --mode a=r paxctl.1 /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/share/man/man1/paxctl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9
shrinking /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/sbin/paxctl
gzipping man pages under /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/sbin
checking for references to /build in /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9...
moving /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/sbin/* to /nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9/bin
/nix/store/vd3awdlmn0cqy5r03wx3w5345ab63zkl-paxctl-0.9
```
