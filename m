From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: fix build on darwin
Date: Sat, 03 Nov 2018 00:21:56 +0000
Message-ID: <49661.c435544769@nixpkgs.nixlore.dev>
In-Reply-To: <49661@nixpkgs.nixlore.dev>
References: <49661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49661#issuecomment-435544769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49661&attempt_id=6fc8fc3e-152d-4590-97e5-1613ac12b0b4)

Attempted: bat

Partial log (click to expand)
```
   Compiling serde_json v1.0.32
   Compiling syntect v3.0.1
    Finished release [optimized] target(s) in 2m 16s
installing
post-installation fixup
gzipping man pages under /nix/store/l3md2bb634w258a5m7zl43545w6rlb03-bat-0.8.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l3md2bb634w258a5m7zl43545w6rlb03-bat-0.8.0/bin
patching script interpreter paths in /nix/store/l3md2bb634w258a5m7zl43545w6rlb03-bat-0.8.0
/nix/store/l3md2bb634w258a5m7zl43545w6rlb03-bat-0.8.0
```
