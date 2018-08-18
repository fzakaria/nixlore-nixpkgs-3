From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: Darwin support, fix dependencies and installed outputs
Date: Sat, 18 Aug 2018 18:21:44 +0000
Message-ID: <45300.c414077202@nixpkgs.nixlore.dev>
In-Reply-To: <45300@nixpkgs.nixlore.dev>
References: <45300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45300#issuecomment-414077202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45300&attempt_id=0866e99f-9e3d-42a7-a3e6-a28824431783)

Attempted: quaternion

Partial log (click to expand)
```
-- Installing: /nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2/bin/quaternion.app/Contents
-- Installing: /nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2/bin/quaternion.app/Contents/Info.plist
-- Installing: /nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2/bin/quaternion.app/Contents/MacOS
-- Installing: /nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2/bin/quaternion.app/Contents/MacOS/quaternion
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2
postPatchMkspecs
postPatchMkspecs
/nix/store/nxy0mg6drqy5zrsnwjvb7sdrcc7bqdh9-quaternion-0.0.9.2
```
