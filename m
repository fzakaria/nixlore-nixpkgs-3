From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 13:07:53 +0000
Message-ID: <39063.c381985659@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381985659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=000f001f-724f-4b6e-b869-33bb0e41e94f)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33
shrinking /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33/bin/file
shrinking /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33/share/man/
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33/lib  /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33/bin
patching script interpreter paths in /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33
checking for references to /build in /nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33...
/nix/store/ys685rq0pl4pg5x317zj8n0fgsawma2i-file-5.33
```
