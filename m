From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.8 -> 0.4.9
Date: Mon, 25 Jun 2018 18:56:42 +0000
Message-ID: <42573.c400058640@nixpkgs.nixlore.dev>
In-Reply-To: <42573@nixpkgs.nixlore.dev>
References: <42573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42573#issuecomment-400058640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42573&attempt_id=4bce89f6-81cf-491e-b786-1f3c68d8a41f)

Attempted: xidlehook

Partial log (click to expand)
```
   Compiling failure v0.1.1
   Compiling xidlehook v0.4.9 (file:///private/tmp/nix-build-xidlehook-0.4.9.drv-0/source)
    Finished release [optimized] target(s) in 97.47 secs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5qh0yzp20jpyzs3vki35zb5llcv7fz8k-xidlehook-0.4.9
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qh0yzp20jpyzs3vki35zb5llcv7fz8k-xidlehook-0.4.9/bin
patching script interpreter paths in /nix/store/5qh0yzp20jpyzs3vki35zb5llcv7fz8k-xidlehook-0.4.9
/nix/store/5qh0yzp20jpyzs3vki35zb5llcv7fz8k-xidlehook-0.4.9
```
