From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with Qt 5.11
Date: Sat, 16 Jun 2018 00:40:43 +0000
Message-ID: <42071.c397773546@nixpkgs.nixlore.dev>
In-Reply-To: <42071@nixpkgs.nixlore.dev>
References: <42071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42071#issuecomment-397773546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42071&attempt_id=bd1ce5de-6b94-45e9-b7ef-6d6412d69fca)

Attempted: ktorrent

Partial log (click to expand)
```
shrinking /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0/lib/qt-5.11/plugins/ktorrent/ktorrent_infowidget.so
shrinking /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0/lib/qt-5.11/plugins/ktorrent/ktorrent_logviewer.so
shrinking /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0/lib/libktcore.so.16.0.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0/lib  /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0/bin
patching script interpreter paths in /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0
checking for references to /build in /nix/store/zhwlrnwb9f1b1yj7dagcv78hxs3j9sj1-ktorrent-5.1.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
```
