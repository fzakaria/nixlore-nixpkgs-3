From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Mon, 15 Oct 2018 06:18:11 +0000
Message-ID: <48434.c429721329@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-429721329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=58d87f06-34c3-4b29-aedf-49344fd660c1)

Attempted: libusb, libusb1

Partial log (click to expand)
```
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bac4zkx3arcm60b7xfk55xa6jng35w8-libusb-compat-0.1.7/lib
patching script interpreter paths in /nix/store/6bac4zkx3arcm60b7xfk55xa6jng35w8-libusb-compat-0.1.7
/nix/store/6bac4zkx3arcm60b7xfk55xa6jng35w8-libusb-compat-0.1.7/lib/libusb-0.1.4.dylib: fixing dylib
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvgv734fi9h8dxm3c9xkp8ibh6wivcfx-libusb-compat-0.1.7-dev/lib  /nix/store/mvgv734fi9h8dxm3c9xkp8ibh6wivcfx-libusb-compat-0.1.7-dev/bin
patching script interpreter paths in /nix/store/mvgv734fi9h8dxm3c9xkp8ibh6wivcfx-libusb-compat-0.1.7-dev
/nix/store/mvgv734fi9h8dxm3c9xkp8ibh6wivcfx-libusb-compat-0.1.7-dev/bin/libusb-config: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/6bac4zkx3arcm60b7xfk55xa6jng35w8-libusb-compat-0.1.7
/nix/store/p3lih2cl4b24l40smj92wsbrah6acsck-libusb-1.0.22
```
