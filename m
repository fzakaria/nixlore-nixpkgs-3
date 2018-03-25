From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: init at 0.11.0
Date: Sun, 25 Mar 2018 12:35:27 +0000
Message-ID: <37680.c375967213@nixpkgs.nixlore.dev>
In-Reply-To: <37680@nixpkgs.nixlore.dev>
References: <37680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37680#issuecomment-375967213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37680&attempt_id=82462b9d-24f6-429c-a5e3-93a229589305)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0
shrinking /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0/bin/inspector
shrinking /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0/bin/compactor
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0/bin
patching script interpreter paths in /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0
checking for references to /build in /nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0...
/nix/store/pxapak96772vc2m5qmlfmzs2chz33fzm-compactor-0.11.0
```
