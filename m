From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-rtsp-server: Init at 1.12.3
Date: Fri, 30 Mar 2018 18:00:42 +0000
Message-ID: <37780.c377583874@nixpkgs.nixlore.dev>
In-Reply-To: <37780@nixpkgs.nixlore.dev>
References: <37780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37780#issuecomment-377583874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37780&attempt_id=248b06b1-825d-4ecb-9141-e9da7281cdbf)

Attempted: gst_all_1.gst-rtsp-server

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wafb6yklr0k54ix1a4s8sfxss2wg9nzx-gst-rtsp-server-1.12.3/lib
patching script interpreter paths in /nix/store/wafb6yklr0k54ix1a4s8sfxss2wg9nzx-gst-rtsp-server-1.12.3
checking for references to /build in /nix/store/wafb6yklr0k54ix1a4s8sfxss2wg9nzx-gst-rtsp-server-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/5j2hhzv0yjw4j25wxcy4gr7ffq0lrpb6-gst-rtsp-server-1.12.3-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5j2hhzv0yjw4j25wxcy4gr7ffq0lrpb6-gst-rtsp-server-1.12.3-dev/lib
patching script interpreter paths in /nix/store/5j2hhzv0yjw4j25wxcy4gr7ffq0lrpb6-gst-rtsp-server-1.12.3-dev
checking for references to /build in /nix/store/5j2hhzv0yjw4j25wxcy4gr7ffq0lrpb6-gst-rtsp-server-1.12.3-dev...
/nix/store/wafb6yklr0k54ix1a4s8sfxss2wg9nzx-gst-rtsp-server-1.12.3
```
