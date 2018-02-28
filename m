From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quota: 4.03 -> 4.04
Date: Wed, 28 Feb 2018 15:46:03 +0000
Message-ID: <35986.c369281381@nixpkgs.nixlore.dev>
In-Reply-To: <35986@nixpkgs.nixlore.dev>
References: <35986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35986#issuecomment-369281381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35986&attempt_id=294254b9-5c43-4b15-a464-416cef9d4f52)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6c0h02d80liz9vsaghvcgqqjb6npqbs4-quota-4.04-doc
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6c0h02d80liz9vsaghvcgqqjb6npqbs4-quota-4.04-doc
checking for references to /build in /nix/store/6c0h02d80liz9vsaghvcgqqjb6npqbs4-quota-4.04-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/hkwrd74biz5mfzxh83n6r9jdhj1f9ldx-quota-4.04-man
gzipping man pages under /nix/store/hkwrd74biz5mfzxh83n6r9jdhj1f9ldx-quota-4.04-man/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hkwrd74biz5mfzxh83n6r9jdhj1f9ldx-quota-4.04-man
checking for references to /build in /nix/store/hkwrd74biz5mfzxh83n6r9jdhj1f9ldx-quota-4.04-man...
/nix/store/xvq0ll11n4pn9hkyysqjh9pa4c44swyc-quota-4.04
```
