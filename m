From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.6.0 -> 6.8.0
Date: Thu, 17 May 2018 10:46:21 +0000
Message-ID: <40653.c389825105@nixpkgs.nixlore.dev>
In-Reply-To: <40653@nixpkgs.nixlore.dev>
References: <40653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40653#issuecomment-389825105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40653&attempt_id=dfabb467-e93e-4a21-b76a-601052538ff8)

Attempted: mlt

Partial log (click to expand)
```
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltnormalize.so
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltopengl.so
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltsox.so
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltkdenlive.so
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltplusgpl.so
shrinking /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib/mlt/libmltgtk2.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/lib  /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0/bin
patching script interpreter paths in /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0
checking for references to /build in /nix/store/xsmh09whsj39h5hc7g0ljj344i5i70zk-mlt-6.8.0...
```
