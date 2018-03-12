From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: don't error on implicit fallthrough
Date: Mon, 12 Mar 2018 19:15:09 +0000
Message-ID: <36807.c372430360@nixpkgs.nixlore.dev>
In-Reply-To: <36807@nixpkgs.nixlore.dev>
References: <36807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36807#issuecomment-372430360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36807&attempt_id=4f9db2bf-c67e-4d5e-9a37-94bd727be25c)

Attempted: fcgiwrap

Partial log (click to expand)
```
moving /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/man to /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0
shrinking /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/sbin/fcgiwrap
gzipping man pages under /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/sbin
patching script interpreter paths in /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0
checking for references to /build in /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0...
moving /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/sbin/* to /nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0/bin
/nix/store/93djvpclm9azwxafklfgxcim42q2x6za-fcgiwrap-1.1.0
```
