From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.06.18.00 -> 2018.06.25.00
Date: Wed, 04 Jul 2018 08:29:15 +0000
Message-ID: <43008.c402404873@nixpkgs.nixlore.dev>
In-Reply-To: <43008@nixpkgs.nixlore.dev>
References: <43008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43008#issuecomment-402404873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43008&attempt_id=4588e9c8-7a03-4f1d-b564-f82b0fc3f418)

Attempted: folly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00
shrinking /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00/lib/libfolly.so.57.0.0
shrinking /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00/lib/libfollybenchmark.so.57.0.0
shrinking /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00/lib/libfollyinit.so.57.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00/lib
patching script interpreter paths in /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00
checking for references to /build in /nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00...
/nix/store/j2ynnjblfcwsz0x8ca4v8hy23aggmlzs-folly-2018.06.25.00
```
