From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamsmtp: fix build after linuxHeaders update to 4.15
Date: Mon, 05 Mar 2018 09:50:01 +0000
Message-ID: <36329.c370365367@nixpkgs.nixlore.dev>
In-Reply-To: <36329@nixpkgs.nixlore.dev>
References: <36329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36329#issuecomment-370365367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36329&attempt_id=18587a0b-9fa2-46e1-8841-ee7108fdb0b9)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10
shrinking /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10/sbin/clamsmtpd
gzipping man pages under /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10/sbin
patching script interpreter paths in /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10
checking for references to /build in /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10...
moving /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10/sbin/* to /nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10/bin
/nix/store/ss674zcpl805d3vs7293n1y2dmb7iism-clamsmtp-1.10
```
