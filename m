From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 01:34:46 +0000
Message-ID: <50293.c438504648@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438504648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=211ebddd-ec96-45e7-aa0c-e586eb49a352)

Attempted: scons, wafHook, wxmupen64plus

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3
shrinking /nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3/bin/wxmupen64plus
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3/bin
patching script interpreter paths in /nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3
checking for references to /build in /nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3...
/nix/store/vj19628jhb1nhxxizz5d71bicm63ffq3-scons-3.0.1
/nix/store/3y6r8nbwcddp2cvxf34xhw4kfb0zw9fl-hook
/nix/store/nwcpvyip3jc2yjj7agjysgk0wzr2lq58-wxmupen64plus-0.3
```
