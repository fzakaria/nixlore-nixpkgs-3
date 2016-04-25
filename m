From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.Yi is broken
Date: Mon, 25 Apr 2016 08:07:36 +0000
Message-ID: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing from http://hydra.cryp.to/build/1720534/nixlog/1/raw:
```
Building yi-0.12.4...
Preprocessing library yi-0.12.4...
[  1 of 149] Compiling Yi.Char.Unicode  ( src/library/Yi/Char/Unicode.hs, dist/build/Yi/Char/Unicode.o )
<command line>: can't load .so/.DLL for: libstdc++.so (libstdc++.so: cannot open shared object file: No such file or directory)
```
Not sure where this error comes from. It feels like it might be related to recent changes related to multiple outputs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14967
