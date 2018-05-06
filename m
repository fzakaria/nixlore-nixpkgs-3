From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todiff: 0.4.0 -> 0.5.0
Date: Sun, 06 May 2018 20:32:46 +0000
Message-ID: <40045.c386910988@nixpkgs.nixlore.dev>
In-Reply-To: <40045@nixpkgs.nixlore.dev>
References: <40045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40045#issuecomment-386910988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40045&attempt_id=6ddb5050-d230-46fc-b2e7-808a35dbaa18)

Attempted: todiff

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0
shrinking /nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0/bin/todiff
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0/bin
patching script interpreter paths in /nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0
checking for references to /build in /nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0...
/nix/store/vxz6n57lm5fz9k2ndw76k19fn0bkymmd-todiff-0.5.0
```
