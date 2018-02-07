From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix CVE-2018-6460
Date: Wed, 07 Feb 2018 09:10:19 +0000
Message-ID: <34692.c363703945@nixpkgs.nixlore.dev>
In-Reply-To: <34692@nixpkgs.nixlore.dev>
References: <34692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34692#issuecomment-363703945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34692&attempt_id=2668eff8-661b-4c88-918a-353e94897475)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0
shrinking /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0/lib/libmpv.so.1.25.0
shrinking /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0/lib  /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0/bin 
patching script interpreter paths in /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0
checking for references to /tmp/nix-build-mpv-0.27.0.drv-0 in /nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0...
/nix/store/lph5xarhqmmx4vf5w4bs5dakfkbk5yi7-mpv-0.27.0
```
