From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perf-linux installation failure
Date: Mon, 03 Aug 2015 07:57:53 +0000
Message-ID: <9095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9095
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am failing to install `perf-linux` on `nix-unstable` right now:

```
$ nix-env -i perf-linux
...
  LD       plugin_jbd2-in.o
ld: cannot load ld backend library 'libld_elf_x86_64.so': libld_elf_x86_64.so: cannot open shared object file: No such file or directory
```

What more details should I provide?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9095
