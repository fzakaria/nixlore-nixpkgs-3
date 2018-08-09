From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncview: init at 2.1.8
Date: Thu, 09 Aug 2018 06:24:40 +0000
Message-ID: <44778.c411650452@nixpkgs.nixlore.dev>
In-Reply-To: <44778@nixpkgs.nixlore.dev>
References: <44778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44778#issuecomment-411650452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44778&attempt_id=fa4f0949-9ca1-4329-ab23-65203a78c9ac)

Attempted: ncview

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ncview-2.1.8'
make[1]: Leaving directory '/build/ncview-2.1.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8
shrinking /nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8/bin/ncview
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8/bin
patching script interpreter paths in /nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8
checking for references to /build in /nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8...
/nix/store/kp6qx9l83cxcc8n380hflil2k384j5lr-ncview-2.1.8
```
