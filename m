From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.7 -> 0.9.6.8
Date: Tue, 14 Aug 2018 18:10:01 +0000
Message-ID: <45034.c412965059@nixpkgs.nixlore.dev>
In-Reply-To: <45034@nixpkgs.nixlore.dev>
References: <45034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45034#issuecomment-412965059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45034&attempt_id=2ac106a8-2573-444f-ab8b-9072aac44579)

Attempted: translate-shell

Partial log (click to expand)
```
[OK] translate-shell installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8
gzipping man pages under /nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8/bin
patching script interpreter paths in /nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8
/nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8/bin/.trans-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8...
/nix/store/bc4fdg7w8d25mk6ymjskfdpm2vwds73r-translate-shell-0.9.6.8
```
