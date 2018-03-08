From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: 0.30.3 -> 0.31.0
Date: Thu, 08 Mar 2018 15:13:41 +0000
Message-ID: <36509.c371516595@nixpkgs.nixlore.dev>
In-Reply-To: <36509@nixpkgs.nixlore.dev>
References: <36509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36509#issuecomment-371516595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36509&attempt_id=cc244a8b-143f-4aab-bbaf-d7e5aa6fb947)

Partial log (click to expand)
```
Successfully installed doit-0.31.0
/build/doit-0.31.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0/lib  /nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0/bin
patching script interpreter paths in /nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0
checking for references to /build in /nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0...
wrapping `/nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0/bin/doit'...
/nix/store/i4lw4l9grrz8q7bycgz3370fcb6iq6xj-doit-0.31.0
```
