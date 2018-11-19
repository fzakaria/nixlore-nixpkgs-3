From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.jsonref: 0.1 -> 0.2
Date: Mon, 19 Nov 2018 00:02:09 +0000
Message-ID: <50622.c439738356@nixpkgs.nixlore.dev>
In-Reply-To: <50622@nixpkgs.nixlore.dev>
References: <50622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50622#issuecomment-439738356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50622&attempt_id=d5156015-f4fb-4079-bed7-021d2ad2cc34)

Attempted: python36Packages.ramlfications

Partial log (click to expand)
```
/build/ramlfications-0.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9/lib  /nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9/bin
patching script interpreter paths in /nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9
checking for references to /build in /nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9...
wrapping `/nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9/bin/ramlfications'...
pytestcachePhase
/nix/store/c8bmilbg7mpaxn98q8zg9l31a1biwjqb-python3.6-ramlfications-0.1.9
```
