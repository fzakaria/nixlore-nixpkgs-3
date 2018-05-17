From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.28 -> 0.29
Date: Thu, 17 May 2018 12:03:51 +0000
Message-ID: <40663.c389842963@nixpkgs.nixlore.dev>
In-Reply-To: <40663@nixpkgs.nixlore.dev>
References: <40663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40663#issuecomment-389842963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40663&attempt_id=f679a89b-66ee-4e6e-b136-81ee391505f6)

Attempted: lsscsi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lsscsi-0.29'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29
shrinking /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29/bin/lsscsi
gzipping man pages under /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29/bin
patching script interpreter paths in /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29
checking for references to /build in /nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29...
/nix/store/2z22y23xx308psxsxn605hsizfhll3jd-lsscsi-0.29
```
