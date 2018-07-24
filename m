From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysofa: init at 0.6 and enable in ffmpeg-full
Date: Tue, 24 Jul 2018 21:20:58 +0000
Message-ID: <43641.c407556206@nixpkgs.nixlore.dev>
In-Reply-To: <43641@nixpkgs.nixlore.dev>
References: <43641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43641#issuecomment-407556206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43641&attempt_id=4b986dba-c470-4444-8475-6b6d2d601903)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0
shrinking /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0/lib  /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0
checking for references to /build in /nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0...
/nix/store/q5pcpkvkzl3p6fnvrz4r53jdsshmrnwi-mpv-0.29.0
```
