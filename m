From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_build_of_=E2=80=98/nix/store/cpkhlkq5gzm1gz9sgawzqxl49hf?= =?utf-8?q?pqyy3-git-2.3.3.drv=E2=80=99_failed?=
Date: Fri, 20 Mar 2015 18:48:51 +0000
Message-ID: <6912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6912
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![capture d ecran 2015-03-20 a 19 44 18](https://cloud.githubusercontent.com/assets/2693150/6758603/8c764e60-cf39-11e4-9e8a-ecab4b2e8136.png)
- `NIX_PATH` points to a clone of https://github.com/NixOS/nixpkgs.git.
- did `$ nix-env -u`
- got the following:

```
[... lots of stuff ...]
building path(s) ‘/nix/store/60266vr5ypahajlnsc1465y0w0c1p619-coreutils-8.23’
unpacking sources
unpacking source archive /nix/store/0cijybc2m6n9g80phq584fb3sgdb3ldi-coreutils-8.23.tar.xz
source root is coreutils-8.23
patching sources
sed: 1: "2i echo Skipping dd spa ...": command i expects \ followed by text
builder for ‘/nix/store/3jymh1pcw8bjdyzgy1xlwf8hlcfxkzis-coreutils-8.23.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dl26yfmsgr943hzda4pcdi5cszfc4gmj-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cpkhlkq5gzm1gz9sgawzqxl49hfpqyy3-git-2.3.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/cpkhlkq5gzm1gz9sgawzqxl49hfpqyy3-git-2.3.3.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6912
