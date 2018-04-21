From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jumanpp: init at 1.02
Date: Sat, 21 Apr 2018 09:07:10 +0000
Message-ID: <39056.c383279749@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056#issuecomment-383279749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39056&attempt_id=546fc21a-c324-4d4a-b693-6b4783ebceea)

Attempted: jumanpp

Partial log (click to expand)
```
-- Installing: /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp/libexec/jumanpp/jumandic.jppmdl
-- Installing: /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp/libexec/jumanpp/jumandic.config
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp
shrinking /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp/bin/jumanpp
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp/libexec  /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp/bin
patching script interpreter paths in /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp
checking for references to /build in /nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp...
/nix/store/f4qwjq7vls79p7vs3vrymq7ljx26k7pb-jumanpp
```
