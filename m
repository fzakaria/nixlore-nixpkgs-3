From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.31 -> 10.32
Date: Mon, 19 Nov 2018 02:40:42 +0000
Message-ID: <50661.c439755055@nixpkgs.nixlore.dev>
In-Reply-To: <50661@nixpkgs.nixlore.dev>
References: <50661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50661#issuecomment-439755055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50661&attempt_id=ea432211-54ff-4c16-aa3e-28d9d4fcda65)

Attempted: pcre2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lww0prrw1k8vdgdhrl1861dkp433sm5g-pcre2-10.32-man
checking for references to /build/ in /nix/store/lww0prrw1k8vdgdhrl1861dkp433sm5g-pcre2-10.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/f1vznbzknim6195p2v7y37f1ph4yqs3q-pcre2-10.32-devdoc
gzipping man pages under /nix/store/f1vznbzknim6195p2v7y37f1ph4yqs3q-pcre2-10.32-devdoc/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f1vznbzknim6195p2v7y37f1ph4yqs3q-pcre2-10.32-devdoc
checking for references to /build/ in /nix/store/f1vznbzknim6195p2v7y37f1ph4yqs3q-pcre2-10.32-devdoc...
Moving /nix/store/g5vw9zv3sy0ly4gc0731hwxddfcwdfa4-pcre2-10.32-bin/bin/pcre2-config to /nix/store/vd8kax499r4j5lzpzkm5jfhkjxxiswx5-pcre2-10.32-dev/bin/pcre2-config
rmdir: failed to remove '/nix/store/g5vw9zv3sy0ly4gc0731hwxddfcwdfa4-pcre2-10.32-bin/bin': Directory not empty
/nix/store/g5vw9zv3sy0ly4gc0731hwxddfcwdfa4-pcre2-10.32-bin
```
