From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: 1.2.2 -> 1.3.0
Date: Tue, 20 Mar 2018 17:32:46 +0000
Message-ID: <37466.c374687724@nixpkgs.nixlore.dev>
In-Reply-To: <37466@nixpkgs.nixlore.dev>
References: <37466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37466#issuecomment-374687724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37466&attempt_id=18f22ce8-f885-4ccd-88f7-26acb47a96a9)

Attempted: lastpass-cli

Partial log (click to expand)
```
install: creating directory '/nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0/share/man'
install: creating directory '/nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0/share/man/man1'
'/tmp/nix-build-lastpass-cli-1.3.0.drv-0/source/build/lpass.1' -> '/nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0/share/man/man1/lpass.1'
[100%] Built target install-doc
post-installation fixup
gzipping man pages under /nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0/bin
patching script interpreter paths in /nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0
/nix/store/zdk87n23g016clflh7smwyfwgcyqnixz-lastpass-cli-1.3.0
```
