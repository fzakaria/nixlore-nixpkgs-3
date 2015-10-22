From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam Aberoth libGL problem
Date: Thu, 22 Oct 2015 00:59:29 +0000
Message-ID: <10526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10526
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Install Steam
2) Install Aberoth game in Steam
3) Run it

```
ERROR: ld.so: object '/home/netsu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/netsu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
jre1.6.0_45/bin/java: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10526
