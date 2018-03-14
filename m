From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 3.26.0 -> 3.28.0
Date: Wed, 14 Mar 2018 10:01:52 +0000
Message-ID: <36975.c372966449@nixpkgs.nixlore.dev>
In-Reply-To: <36975@nixpkgs.nixlore.dev>
References: <36975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36975#issuecomment-372966449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36975&attempt_id=3c44ef6b-707e-42b8-ac4d-e703ae4b9586)

Attempted: evince

Partial log (click to expand)
```
shrinking /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/lib/evince/4/backends/libdjvudocument.so
shrinking /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/lib/evince/4/backends/libpsdocument.so
shrinking /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/lib/evince/4/backends/libpdfdocument.so
shrinking /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/lib/libevdocument3.so.4.0.0
gzipping man pages under /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/lib  /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/libexec  /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0/bin
patching script interpreter paths in /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0
checking for references to /build in /nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0...
/nix/store/4xgvk0cdmsg2vmg120zpmw0kb9k4p3vr-evince-3.28.0
```
