From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnustep.base fails with undefined symbol: xmemdup
Date: Sat, 04 Jan 2020 09:35:48 +0000
Message-ID: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks nixpkgs-unstable from advancing.
https://hydra.nixos.org/build/109464669/nixlog/1
```
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/build/gnustep-base-1.26.0':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/hm1p3p0jx93vqrx2rbws0h8yra73496x-gnustep-base-1.26.0.drv' failed with exit code 77
```

cc @ashalkhakov  @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76927
