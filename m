From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.8.2 -> 6.9.0
Date: Thu, 06 Sep 2018 23:15:36 +0000
Message-ID: <46228.c419271402@nixpkgs.nixlore.dev>
In-Reply-To: <46228@nixpkgs.nixlore.dev>
References: <46228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46228#issuecomment-419271402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46228&attempt_id=d3aed3f5-9ce1-426d-b38b-32e575501967)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0/share/onig/README.md
-- Installing: /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0
shrinking /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0/lib/libonig.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0/lib
patching script interpreter paths in /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0
checking for references to /build in /nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0...
/nix/store/my756yh1vlf5dyypgp1i1wd1lp0mcjy1-onig-6.9.0
```
