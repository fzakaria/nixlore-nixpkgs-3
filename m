From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 22:43:17 +0000
Message-ID: <45823.c417491063@nixpkgs.nixlore.dev>
In-Reply-To: <45823@nixpkgs.nixlore.dev>
References: <45823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45823#issuecomment-417491063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45823&attempt_id=4c71dacd-b16c-4e79-96ea-c2fe0724d110)

Attempted: lightdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/lib  /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/libexec  /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/bin  /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0
checking for references to /build in /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0...
moving /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/sbin/* to /nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/3hkwrzqnd6g45vsjj6yf5h78mf84qxgz-lightdm-1.28.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hkwrzqnd6g45vsjj6yf5h78mf84qxgz-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/3hkwrzqnd6g45vsjj6yf5h78mf84qxgz-lightdm-1.28.0-dev
checking for references to /build in /nix/store/3hkwrzqnd6g45vsjj6yf5h78mf84qxgz-lightdm-1.28.0-dev...
/nix/store/5jjcyjvaf8iflhjsiqcfp8xv7fsjy9zg-lightdm-1.28.0
```
