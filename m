From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 01:15:02 +0000
Message-ID: <46078.c418567162@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418567162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46078&attempt_id=ffa82d2e-4bfd-4e93-b05e-142f50645ae3)

Attempted: ffmpeg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2887rms3666syjnp5czaa8k0yy5zm04z-ffmpeg-3.4.4-man
gzipping man pages under /nix/store/2887rms3666syjnp5czaa8k0yy5zm04z-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2887rms3666syjnp5czaa8k0yy5zm04z-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/2887rms3666syjnp5czaa8k0yy5zm04z-ffmpeg-3.4.4-man...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
Moving /nix/store/3krsfky80xlm94x4lww7vjsdy3ny9hnd-ffmpeg-3.4.4/bin to /nix/store/b0bk70ndy3k7f12jiya1rhs1kmi7v9cs-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/3krsfky80xlm94x4lww7vjsdy3ny9hnd-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/3krsfky80xlm94x4lww7vjsdy3ny9hnd-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/5wkzjf3vjlh54qrh15fmj01i65g1xw4q-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/3krsfky80xlm94x4lww7vjsdy3ny9hnd-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
```
