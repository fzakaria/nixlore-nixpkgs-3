From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atom editor ships ctags as unpatched elf file
Date: Wed, 18 May 2016 08:20:00 +0000
Message-ID: <15528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15528
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error in atom:
`/nix/store/safifs3sn53qjipqgi721ssv79ldda76-atom-1.5.3/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux`. Make sure `/nix/store/safifs3sn53qjipqgi721ssv79ldda76-atom-1.5.3/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux` is installed and on your PATH

$ file l/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux 
/nix/store/safifs3sn53qjipqgi721ssv79ldda76-atom-1.5.3/share/atom/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.15, BuildID[sha1]=533c7d4053e1bf666783925a192552c0052b11d9, stripped


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15528
