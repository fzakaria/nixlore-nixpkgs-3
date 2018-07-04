From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.2 -> 1.3
Date: Wed, 04 Jul 2018 03:40:02 +0000
Message-ID: <42971.c402354110@nixpkgs.nixlore.dev>
In-Reply-To: <42971@nixpkgs.nixlore.dev>
References: <42971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42971#issuecomment-402354110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42971&attempt_id=b11730da-8c97-4223-a99d-61e931c312d6)

Attempted: pdd

Partial log (click to expand)
```
install -m644 README.md /nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3/share/doc/pdd
rm -f pdd.1.gz
post-installation fixup
gzipping man pages under /nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3/bin
patching script interpreter paths in /nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3
/nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/89ammdpygm0cx2y4184x4kfvsncc0dsr-python3-3.6.5/bin/python3"
wrapping `/nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3/bin/pdd'...
/nix/store/5i93lrjhnxldna3k4jc01k0nz8249mfa-pdd-1.3
```
