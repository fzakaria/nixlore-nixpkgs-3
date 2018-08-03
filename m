From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: use python3Packages
Date: Fri, 03 Aug 2018 14:09:30 +0000
Message-ID: <44402.c410265380@nixpkgs.nixlore.dev>
In-Reply-To: <44402@nixpkgs.nixlore.dev>
References: <44402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44402#issuecomment-410265380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44402&attempt_id=9521c13b-3cba-4a2b-8435-41e68b913309)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-3.0.3
/build/doitlive-3.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3/lib  /nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3/bin
patching script interpreter paths in /nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3
checking for references to /build in /nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3...
wrapping `/nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3/bin/doitlive'...
/nix/store/6z6xch0rvz4g12jsr5i5skz8v4wm8spc-doitlive-3.0.3
```
