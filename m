From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix 2.1 on 18.09
Date: Thu, 06 Sep 2018 19:33:34 +0000
Message-ID: <46192.c419214996@nixpkgs.nixlore.dev>
In-Reply-To: <46192@nixpkgs.nixlore.dev>
References: <46192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46192#issuecomment-419214996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46192&attempt_id=37dd51e2-e171-410e-9f80-23fc517a3e6f)

Attempted: nix, nix-plugins

Partial log (click to expand)
```
-- Installing: /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0/lib/nix/plugins/libnix-extra-builtins.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0
shrinking /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0/lib/nix/plugins/libnix-extra-builtins.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0/lib
patching script interpreter paths in /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0
checking for references to /build in /nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0...
/nix/store/xps2684jmj85nak2bzi2ra1laanscxmd-nix-2.1.1
/nix/store/qds53k4bvgbl78c001bjzryg8cgfac0c-nix-plugins-5.0.0
```
