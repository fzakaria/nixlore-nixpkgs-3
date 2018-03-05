From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add support for CHM, ZIP and markdown files
Date: Mon, 05 Mar 2018 06:05:29 +0000
Message-ID: <36324.c370318881@nixpkgs.nixlore.dev>
In-Reply-To: <36324@nixpkgs.nixlore.dev>
References: <36324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36324#issuecomment-370318881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36324&attempt_id=3f107b23-9caa-4b01-9eeb-9034b3a3b3af)

Partial log (click to expand)
```
shrinking /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_epub.so
shrinking /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_tiff.so
shrinking /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_kimgio.so
gzipping man pages under /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/lib  /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2/bin 
patching script interpreter paths in /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2
checking for references to /tmp/nix-build-okular-17.12.2.drv-0 in /nix/store/n4hfcrxnkn4xhx5f3ax21pvq08v0kwxy-okular-17.12.2...
postPatchMkspecs
postPatchMkspecs
```
