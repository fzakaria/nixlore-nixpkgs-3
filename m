From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Tue, 16 Oct 2018 23:12:00 +0000
Message-ID: <48593.c430433121@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430433121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=83035b6b-fccb-427a-be25-4803d8b8d80f)

Attempted: kod, xi-gtk

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30
shrinking /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30/bin/.xi-gtk-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30/bin
patching script interpreter paths in /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30
checking for references to /build in /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30...
Wrapping program /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30/bin/xi-gtk
Wrapping program /nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30/bin/.xi-gtk-wrapped
/nix/store/0bzchn97j85n8zav70mzf3bc5qmn7lj8-kod-unstable-2018-10-16-bin
/nix/store/pxga88rmp9qkwgvv3bymhx4lc5agpcnc-xi-gtk-2018-07-30
```
