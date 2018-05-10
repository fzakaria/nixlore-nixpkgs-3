From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: init at 1.30
Date: Thu, 10 May 2018 16:09:37 +0000
Message-ID: <40287.c388101801@nixpkgs.nixlore.dev>
In-Reply-To: <40287@nixpkgs.nixlore.dev>
References: <40287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40287#issuecomment-388101801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40287&attempt_id=0a8872aa-9cb6-4195-a90e-351559782b59)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30
shrinking /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30/bin/tio
gzipping man pages under /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30/bin
patching script interpreter paths in /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30
checking for references to /build in /nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30...
/nix/store/kh1pzd3dnm37p4lk2b3jjf2171flaqnd-tio-1.30
```
