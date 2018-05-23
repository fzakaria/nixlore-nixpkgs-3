From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Wed, 23 May 2018 14:29:55 +0000
Message-ID: <40925.c391368512@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391368512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=12b757ce-934e-4ff4-bab4-9f0f90680490)

Attempted: pythonPackages.invoice2data

The following builds were skipped because they don't evaluate on x86_64-linux: .

Partial log (click to expand)
```
Installing collected packages: invoice2data
Successfully installed invoice2data-0.2.92
/build/invoice2data-0.2.92
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92/lib  /nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92/bin
patching script interpreter paths in /nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92
checking for references to /build in /nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92...
wrapping `/nix/store/x4yq65qgrcj1xvvrkkyvhpdwnrxdpc11-python2.7-invoice2data-0.2.92/bin/invoice2data'...
```
