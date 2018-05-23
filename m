From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.screengrab: 1.97 -> 1.98
Date: Wed, 23 May 2018 03:25:31 +0000
Message-ID: <40953.c391208570@nixpkgs.nixlore.dev>
In-Reply-To: <40953@nixpkgs.nixlore.dev>
References: <40953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40953#issuecomment-391208570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40953&attempt_id=10fda153-1422-48f5-a685-fbabe7c0567c)

Attempted: lxqt.screengrab

Partial log (click to expand)
```
shrinking /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98/lib/screengrab/libextedit.so.1.0.0
shrinking /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98/lib/screengrab/libuploader.so.1.0.0
shrinking /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98/bin/screengrab
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98/lib  /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98/bin
patching script interpreter paths in /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98
checking for references to /build in /nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98...
postPatchMkspecs
postPatchMkspecs
/nix/store/5j3l5ilnc3xq8gd3ps300jinzsni39bf-screengrab-1.98
```
