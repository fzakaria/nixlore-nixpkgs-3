From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.1.0 -> 3.2.5
Date: Fri, 09 Mar 2018 02:34:19 +0000
Message-ID: <36592.c371694233@nixpkgs.nixlore.dev>
In-Reply-To: <36592@nixpkgs.nixlore.dev>
References: <36592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36592#issuecomment-371694233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36592&attempt_id=df09bdf7-3759-4a8d-90d9-50de990cf633)

Partial log (click to expand)
```
/tmp/nix-build-gzdoom-3.2.5.drv-0/source/build/zd_extra.pk3 contains 135 files (updated 135)
[100%] Built target zd_extra_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5
shrinking /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5/lib/gzdoom/gzdoom
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5/lib  /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5/bin 
patching script interpreter paths in /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5
checking for references to /tmp/nix-build-gzdoom-3.2.5.drv-0 in /nix/store/m0ms0fpwwi306zq5as89r1kb40bhba8n-gzdoom-3.2.5...
```
