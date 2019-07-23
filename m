From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.libreoffice build broken on master/unstable
Date: Tue, 23 Jul 2019 06:07:48 +0000
Message-ID: <65289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65289
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/96651762

Excerpt:

```
[build CXX] sfx2/source/dialog/tplpitem.cxx
[build CXX] sfx2/source/dialog/versdlg.cxx
[build CXX] sfx2/source/doc/DocumentMetadataAccess.cxx
[build CXX] sfx2/source/doc/Metadatable.cxx
[build CXX] sfx2/source/doc/QuerySaveDocument.cxx
make[1]: /bin/sh: Command not found
make[1]: *** [/build/libreoffice-6.1.5.2/solenv/gbuild/LinkTarget.mk:291: /build/libreoffice-6.1.5.2/workdir/CxxObject/sfx2/source/doc/QuerySaveDocument.o] Error 127
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:288: build] Error 2
builder for '/nix/store/gdyacm7f44pcyv7b6z4x4zcd3zd1dhys-libreoffice-6.1.5.2.drv' failed with exit code 2
```

**Metadata**
nixpkgs rev 62cb4f72282b228a9072452448b0574170bebc06

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65289
