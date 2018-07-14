From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add gtk2 dependency
Date: Sat, 14 Jul 2018 20:03:01 +0000
Message-ID: <43379.c405046522@nixpkgs.nixlore.dev>
In-Reply-To: <43379@nixpkgs.nixlore.dev>
References: <43379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43379#issuecomment-405046522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43379&attempt_id=1b11f2a4-5cf2-4a20-9433-1d6cb44e25b2)

Attempted: electron

The following builds were skipped because they don't evaluate on x86_64-linux: rambox

Partial log (click to expand)
```
  inflating: /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/lib/electron/locales/el.pak  
shrinking RPATHs of ELF executables and libraries in /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2
shrinking /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/lib/electron/libffmpeg.so
shrinking /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/lib/electron/libnode.so
shrinking /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/lib/electron/electron
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/lib  /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2/bin 
patching script interpreter paths in /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2
checking for references to /tmp/nix-build-electron-1.8.2.drv-0 in /nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2...
/nix/store/gqqffzmwfvg356xgvpwd50c037nc21l2-electron-1.8.2
```
