From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albert: 0.14.21 -> 0.14.22
Date: Wed, 31 Oct 2018 00:33:51 +0000
Message-ID: <49500.c434519778@nixpkgs.nixlore.dev>
In-Reply-To: <49500@nixpkgs.nixlore.dev>
References: <49500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49500#issuecomment-434519778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49500&attempt_id=043c7960-34df-4a5e-8fc3-7dd7fc5db0bf)

Attempted: albert

Partial log (click to expand)
```
shrinking /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22/libs/albert/plugins/libchromebookmarks.so
shrinking /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22/libs/albert/plugins/libwidgetboxmodel.so
shrinking /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22/libs/albert/plugins/libmpris.so
shrinking /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22/libs/albert/plugins/libfirefoxbookmarks.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22/bin
patching script interpreter paths in /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22
checking for references to /build in /nix/store/0ssgzhxh40qkfvp1s91m353i5pxlaz9x-albert-0.14.22...
postPatchMkspecs
postPatchMkspecs
```
