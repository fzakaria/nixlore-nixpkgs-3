From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl-PerlMagick-6.87 doesn't compile
Date: Mon, 30 Mar 2015 02:14:18 +0000
Message-ID: <7077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7077
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing from http://hydra.cryp.to/build/700620/nixlog/1/raw:

```
cc  -L/usr/local/lib -lMagickCore-6.Q16 -shared -O2 -L/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib -fstack-protector  Magick.o  -o blib/arch/auto/Image/Magick/Magick.so  \
   -lm      \

/nix/store/1j0vizfh6kalnkxjbchladh2f2q3wrgf-binutils-2.23.1/bin/ld: cannot find -lMagickCore-6.Q16
collect2: error: ld returned 1 exit status
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7077
