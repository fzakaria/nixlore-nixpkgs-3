From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseeffects: init at 4.1.3
Date: Sun, 08 Jul 2018 23:54:44 +0000
Message-ID: <43236.c403327091@nixpkgs.nixlore.dev>
In-Reply-To: <43236@nixpkgs.nixlore.dev>
References: <43236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43236#issuecomment-403327091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43236&attempt_id=0357018e-f453-4a5f-98b0-4cfeb8f33f9a)

Attempted: gst_all_1.gst-plugins-bad, pulseeffects

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kkvjw86yf0f9famy4p0n8sgn5vgajdb3-gst-plugins-bad-1.14.0/lib  /nix/store/kkvjw86yf0f9famy4p0n8sgn5vgajdb3-gst-plugins-bad-1.14.0/bin
patching script interpreter paths in /nix/store/kkvjw86yf0f9famy4p0n8sgn5vgajdb3-gst-plugins-bad-1.14.0
checking for references to /build in /nix/store/kkvjw86yf0f9famy4p0n8sgn5vgajdb3-gst-plugins-bad-1.14.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/bpvdz6vnwnz5wzaxjc0afrhrscn7r85i-gst-plugins-bad-1.14.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpvdz6vnwnz5wzaxjc0afrhrscn7r85i-gst-plugins-bad-1.14.0-dev/lib
patching script interpreter paths in /nix/store/bpvdz6vnwnz5wzaxjc0afrhrscn7r85i-gst-plugins-bad-1.14.0-dev
checking for references to /build in /nix/store/bpvdz6vnwnz5wzaxjc0afrhrscn7r85i-gst-plugins-bad-1.14.0-dev...
cannot build derivation '/nix/store/d8gi42q4kv5cysfs29b1l5q3aykpryj7-pulseeffects-4.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d8gi42q4kv5cysfs29b1l5q3aykpryj7-pulseeffects-4.1.3.drv' failed
```
