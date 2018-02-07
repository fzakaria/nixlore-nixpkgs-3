From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix CVE-2018-6460
Date: Wed, 07 Feb 2018 09:13:54 +0000
Message-ID: <34692.c363704897@nixpkgs.nixlore.dev>
In-Reply-To: <34692@nixpkgs.nixlore.dev>
References: <34692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34692#issuecomment-363704897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34692&attempt_id=3a395bbc-a476-487f-afe5-04afbfc74246)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0
shrinking /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0/bin/.mpv-wrapped
shrinking /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0/lib  /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0/bin
patching script interpreter paths in /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0
checking for references to /build in /nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0...
/nix/store/m61dl96rfihn1jjr7jpinsc26bspwy35-mpv-0.27.0
```
