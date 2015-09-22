From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing texlive.combined.scheme-full fails
Date: Tue, 22 Sep 2015 20:18:51 +0000
Message-ID: <10005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10005
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `bash` tells us: `Argument list too long` :(

Here is the error within `16.03pre69386.eeea90a (Emu)`:

```
nix-env -iA nixos.texlive.combined.scheme-full
installing ‘texlive-combined-full-2015’
these derivations will be built:
  /nix/store/7va3pwqzyfck0w4cmlvdfj698pprfyif-texlive-combined-full-2015.drv
building path(s) ‘/nix/store/san3fa70glnl4m16p3if0xlrmmyin05k-texlive-combined-full-2015’
while setting up the build environment: executing ‘/nix/store/bfd579lvzlgcqcsbbs4n4aji7sxm45nx-bash-4.3-p42/bin/bash’: Argument list too long
builder for ‘/nix/store/7va3pwqzyfck0w4cmlvdfj698pprfyif-texlive-combined-full-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/7va3pwqzyfck0w4cmlvdfj698pprfyif-texlive-combined-full-2015.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10005
