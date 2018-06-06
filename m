From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.03.00 -> 18.05.00
Date: Wed, 06 Jun 2018 11:36:27 +0000
Message-ID: <41563.c395037962@nixpkgs.nixlore.dev>
In-Reply-To: <41563@nixpkgs.nixlore.dev>
References: <41563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41563#issuecomment-395037962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41563&attempt_id=51b85f99-c8d4-4110-9505-ef0b4764416b)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/bin/fwts
shrinking /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/bin/kernelscan
gzipping man pages under /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/lib  /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00/bin
patching script interpreter paths in /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00
checking for references to /build in /nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00...
/nix/store/v5wy7231jv43gnni4s3jcq0lz1qx21bs-fwts-18.05.00
```
