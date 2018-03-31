From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.0 -> 1.10.3
Date: Sat, 31 Mar 2018 13:56:22 +0000
Message-ID: <38202.c377694831@nixpkgs.nixlore.dev>
In-Reply-To: <38202@nixpkgs.nixlore.dev>
References: <38202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38202#issuecomment-377694831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38202&attempt_id=52481dc0-044c-48b7-86e3-9b579945766d)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/n8n0mni9napp22iysmlbmn3nsmjinkmf-libinput-1.10.3/libexec/libinput/libinput-measure-touch-size: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ak3w5lrmzkznhkqmickq5km0adx53x2l-python3-3.6.5/bin/python3"
/nix/store/n8n0mni9napp22iysmlbmn3nsmjinkmf-libinput-1.10.3/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ak3w5lrmzkznhkqmickq5km0adx53x2l-python3-3.6.5/bin/python3"
/nix/store/n8n0mni9napp22iysmlbmn3nsmjinkmf-libinput-1.10.3/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ak3w5lrmzkznhkqmickq5km0adx53x2l-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/n8n0mni9napp22iysmlbmn3nsmjinkmf-libinput-1.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/s4961qr594d5iw45lc8rcb2zf57fak1p-libinput-1.10.3-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4961qr594d5iw45lc8rcb2zf57fak1p-libinput-1.10.3-dev/lib
patching script interpreter paths in /nix/store/s4961qr594d5iw45lc8rcb2zf57fak1p-libinput-1.10.3-dev
checking for references to /build in /nix/store/s4961qr594d5iw45lc8rcb2zf57fak1p-libinput-1.10.3-dev...
/nix/store/n8n0mni9napp22iysmlbmn3nsmjinkmf-libinput-1.10.3
```
