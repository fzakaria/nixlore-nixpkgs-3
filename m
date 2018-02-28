From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 4.1.2 -> 5.0.0
Date: Wed, 28 Feb 2018 17:41:49 +0000
Message-ID: <36005.c369320490@nixpkgs.nixlore.dev>
In-Reply-To: <36005@nixpkgs.nixlore.dev>
References: <36005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36005#issuecomment-369320490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36005&attempt_id=33846f95-60bf-4bb7-a697-e52ac2af62bc)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0
shrinking /nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0/lib/librtaudio.so.6.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0/lib
patching script interpreter paths in /nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0
checking for references to /build in /nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/vs0xv6yaahznaz7fzlqnj3idvxlqsmvy-rtaudio-5.0.0
```
