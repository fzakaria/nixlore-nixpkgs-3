From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.0 -> 3.3.1
Date: Fri, 09 Mar 2018 13:35:25 +0000
Message-ID: <36643.c371813410@nixpkgs.nixlore.dev>
In-Reply-To: <36643@nixpkgs.nixlore.dev>
References: <36643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36643#issuecomment-371813410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36643&attempt_id=aef12359-aba8-4ba3-9154-d689f0634067)

Partial log (click to expand)
```
shrinking /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1/lib/libosdGPU.so.3.3.1
shrinking /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1/lib/libosdCPU.so.3.3.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1/lib  /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1/bin 
patching script interpreter paths in /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1
checking for references to /tmp/nix-build-opensubdiv-3.3.1.drv-0 in /nix/store/68xswr0fs8b098ww8l832z2gljmfgpwd-opensubdiv-3.3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/pmxzk9w6xm3h5q3g0n7yp8g9fg870wjc-opensubdiv-3.3.1-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/pmxzk9w6xm3h5q3g0n7yp8g9fg870wjc-opensubdiv-3.3.1-dev
checking for references to /tmp/nix-build-opensubdiv-3.3.1.drv-0 in /nix/store/pmxzk9w6xm3h5q3g0n7yp8g9fg870wjc-opensubdiv-3.3.1-dev...
```
