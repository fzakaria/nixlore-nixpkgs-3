From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25p1 -> 1.8.26
Date: Thu, 15 Nov 2018 19:21:46 +0000
Message-ID: <50422.c439159055@nixpkgs.nixlore.dev>
In-Reply-To: <50422@nixpkgs.nixlore.dev>
References: <50422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50422#issuecomment-439159055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50422&attempt_id=bb20438f-cc82-448b-ad76-aeffeb1d7b9f)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/bin/sudoreplay
shrinking /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/bin/sudo
shrinking /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/bin/cvtsudoers
gzipping man pages under /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/share/man/
strip is /nix/store/cr415sky7bmrpyp63adqhaaslj83b15w-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/libexec  /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/bin  /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/sbin
patching script interpreter paths in /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26
checking for references to /build in /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26...
moving /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/sbin/* to /nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26/bin
/nix/store/9g2i6iccw3z5w7gpkfxmlkq9q27gn5mx-sudo-1.8.26
```
