From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencsg: 1.4.0 -> 1.4.2
Date: Wed, 28 Feb 2018 08:29:39 +0000
Message-ID: <35934.c369158844@nixpkgs.nixlore.dev>
In-Reply-To: <35934@nixpkgs.nixlore.dev>
References: <35934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35934#issuecomment-369158844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35934&attempt_id=7ed4c395-0686-4d46-a320-173a8b2865ec)

Partial log (click to expand)
```
mkdir: created directory '/nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2/share/doc/opencsg'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2
shrinking /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2/lib/libopencsg.so.1.4.2
shrinking /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2/bin/opencsgexample
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2/lib  /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2/bin
patching script interpreter paths in /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2
checking for references to /build in /nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2...
/nix/store/z9ls3pwwm7i581kwmcamir60lk22zs2r-opencsg-1.4.2
```
