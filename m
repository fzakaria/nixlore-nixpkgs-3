From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable parallel building for rtaudio and rtmidi
Date: Fri, 29 Jun 2018 23:11:55 +0000
Message-ID: <42678.c401495746@nixpkgs.nixlore.dev>
In-Reply-To: <42678@nixpkgs.nixlore.dev>
References: <42678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42678#issuecomment-401495746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42678&attempt_id=f38745a0-e5a5-4c15-863e-62861cd8fabd)

Attempted: rtaudio, rtmidi

The following builds were skipped because they don't evaluate on aarch64-linux: i-score

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0
shrinking /nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0/lib/librtaudio.so.6.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0/lib
patching script interpreter paths in /nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0
checking for references to /build in /nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0...
/nix/store/w7ncf7b7rnhmnacd15m3i8j51n0vc5al-rtaudio-5.0.0
/nix/store/1xlqzfxnpmqnr9vz7l3kv74hyd9w07yw-rtmidi-2.1.1
```
