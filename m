From: "m-a-t" <m-a-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lsof-4.87 fails on Mac OS X 10.9
Date: Sun, 02 Nov 2014 12:46:34 +0000
Message-ID: <4778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4778
X-GitHub-Login: m-a-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on 28.10.2014 to build git-annex from source (`nix-env --option use-binary-caches false -i git-annex`) on Mac OS X 10.9 in a fresh nix store. It fails with
```
lsof_4.87_src/lsof.8
lsof_4.87_src/lsof.man
patching sources
configuring
./Configure: line 39: which: command not found
Unknown Darwin release: 13.3.0
Assuming Darwin 11.0
FATAL: can't find libproc.h
builder for `/nix/store/jfkx0f8gxc72z8hxwnzbnd4qfydn4nyr-lsof-4.87.drv' failed with exit code 1
cannot build derivation `/nix/store/izb60y2ak445zfkxikn8kbdb5izr0z68-git-annex-5.20141013.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4778
