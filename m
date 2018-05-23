From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.screengrab: 1.97 -> 1.98
Date: Wed, 23 May 2018 02:47:33 +0000
Message-ID: <40953.c391203297@nixpkgs.nixlore.dev>
In-Reply-To: <40953@nixpkgs.nixlore.dev>
References: <40953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40953#issuecomment-391203297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40953&attempt_id=1804517d-910d-4b3a-af4e-cc24655083ce)

Attempted: lxqt.screengrab

Partial log (click to expand)
```
shrinking /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98/bin/screengrab
shrinking /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98/lib/screengrab/libuploader.so.1.0.0
shrinking /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98/lib/screengrab/libextedit.so.1.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98/lib  /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98/bin
patching script interpreter paths in /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98
checking for references to /build in /nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98...
postPatchMkspecs
postPatchMkspecs
/nix/store/6y1awz03bn5lnd59fdv3a2qgn4p4i3vh-screengrab-1.98
```
