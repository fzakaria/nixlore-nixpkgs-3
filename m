From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Wed, 23 May 2018 14:29:50 +0000
Message-ID: <40925.c391368479@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391368479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=0485aec5-7c7f-4e4b-9e98-3a8945f852d9)

Attempted: pythonPackages.invoice2data

The following builds were skipped because they don't evaluate on aarch64-linux: .

Partial log (click to expand)
```
Successfully installed invoice2data-0.2.92
/build/invoice2data-0.2.92
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92/lib  /nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92/bin
patching script interpreter paths in /nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92
checking for references to /build in /nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92...
wrapping `/nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92/bin/invoice2data'...
/nix/store/ziqz5y966s43517dx4100fqawnb8dn8x-python2.7-invoice2data-0.2.92
```
