From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Sat, 04 Aug 2018 10:53:26 +0000
Message-ID: <44447.c410441317@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-410441317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=f386248f-919c-4b7e-9a16-8a990e325a48)

Attempted: glib, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.objc4, hydra

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfwa0i366sspmy7hsd25q7dgcb4z2yb1-paprefs-1.0/bin
patching script interpreter paths in /nix/store/pfwa0i366sspmy7hsd25q7dgcb4z2yb1-paprefs-1.0
checking for references to /build in /nix/store/pfwa0i366sspmy7hsd25q7dgcb4z2yb1-paprefs-1.0...
/nix/store/giqpyv4zxq6krz15hgwj7gmnilz5fqz0-glib-2.56.0
/nix/store/6w56ng8h00cyvqhjavwj1q1c1r9aqash-libuv-1.21.0
/nix/store/9x234jrpx3j4wdmsyr5gk9a8cngi4kdk-mesa-noglu-18.1.5
/nix/store/pfwa0i366sspmy7hsd25q7dgcb4z2yb1-paprefs-1.0
/nix/store/iki8pnc5xk7jy6pvmswx544p48032jkz-pulseaudio-12.2
/nix/store/a9sp852rzms8bi528d5ixlqlv8g7nh45-wxwidgets-3.0.4
```
