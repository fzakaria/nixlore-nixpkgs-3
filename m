From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Fri, 10 Aug 2018 16:17:46 +0000
Message-ID: <44632.c412132370@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-412132370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=7bfeed79-3489-4a74-90b2-83329b97091f)

Attempted: putty

Partial log (click to expand)
```
shrinking /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/bin/putty
shrinking /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/bin/plink
shrinking /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/bin/pterm
shrinking /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/bin/puttygen
gzipping man pages under /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70/bin
patching script interpreter paths in /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70
checking for references to /build in /nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70...
/nix/store/8c9j6vvbp35qhav77zgdy5sp7111pp60-putty-0.70
```
