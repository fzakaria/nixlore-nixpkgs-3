From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Fri, 13 Jul 2018 22:58:43 +0000
Message-ID: <43415.c404973882@nixpkgs.nixlore.dev>
In-Reply-To: <43415@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#issuecomment-404973882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43415&attempt_id=3175b05e-2050-49b5-8c55-4046a63d0a83)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/lsqi3p5qp000xka0ppw3hiziqgsskc05-termite-13/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lsqi3p5qp000xka0ppw3hiziqgsskc05-termite-13/bin
patching script interpreter paths in /nix/store/lsqi3p5qp000xka0ppw3hiziqgsskc05-termite-13
checking for references to /build in /nix/store/lsqi3p5qp000xka0ppw3hiziqgsskc05-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/zy25fihv5jzfdmwy3p1ap0gfdvjkbvqd-termite-13-terminfo
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zy25fihv5jzfdmwy3p1ap0gfdvjkbvqd-termite-13-terminfo
checking for references to /build in /nix/store/zy25fihv5jzfdmwy3p1ap0gfdvjkbvqd-termite-13-terminfo...
/nix/store/lsqi3p5qp000xka0ppw3hiziqgsskc05-termite-13
```
