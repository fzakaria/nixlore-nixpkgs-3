From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.4 -> 4.2.5
Date: Wed, 28 Feb 2018 18:31:14 +0000
Message-ID: <36072.c369336428@nixpkgs.nixlore.dev>
In-Reply-To: <36072@nixpkgs.nixlore.dev>
References: <36072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36072#issuecomment-369336428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36072&attempt_id=d4805fd6-77a1-4458-9dbf-ce9e62c7ec65)

Partial log (click to expand)
```
find /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5/share/tvheadend -name .git -exec rm -rf {} \; &>/dev/null || /bin/true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5
shrinking /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5/bin/.tvheadend-wrapped
gzipping man pages under /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5/bin
patching script interpreter paths in /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5
checking for references to /build in /nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5...
/nix/store/pvyd0xh63acgcr5qb67dgyhimflqb3dv-tvheadend-4.2.5
```
