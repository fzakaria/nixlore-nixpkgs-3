From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "unpacking source archive" failures
Date: Sun, 25 Jan 2015 13:15:06 +0000
Message-ID: <5954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5954
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nixos-rebuild on top of master I'm getting failures like this:

```
unpacking source archive /tmp/nix-build-Recode-2fd8385658e5a08700e3b916053f6680ff85fdbd-src.drv-0/Recode-2fd8385658e5a08700e3b916053f6680ff85fdbd-src
do not know how to unpack source archive /tmp/nix-build-Recode-2fd8385658e5a08700e3b916053f6680ff85fdbd-src.drv-0/Recode-2fd8385658e5a08700e3b916053f6680ff85fdbd-src
builder for ‘/nix/store/7j3w4a07151m2d4y9y6qy57i1szsbphc-Recode-2fd8385658e5a08700e3b916053f6680ff85fdbd-src.drv’ failed with exit code 1
```

Maybe a problem with fetchzip ? @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5954
