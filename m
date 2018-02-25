From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: use devel version with slog fix
Date: Sun, 25 Feb 2018 14:37:42 +0000
Message-ID: <35507.c368314417@nixpkgs.nixlore.dev>
In-Reply-To: <35507@nixpkgs.nixlore.dev>
References: <35507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35507#issuecomment-368314417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35507&attempt_id=1816ed94-2380-4a15-bee5-c62818107898)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel
shrinking /nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel/bin/geckodriver
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel/bin 
patching script interpreter paths in /nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel
checking for references to /tmp/nix-build-geckodriver-0.19.x-devel.drv-0 in /nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel...
/nix/store/ibb375pk56sj5hm1n1maya8ma6w6xcws-geckodriver-0.19.x-devel
```
