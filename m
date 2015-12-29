From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hscolor fails to build
Date: Tue, 29 Dec 2015 11:28:58 +0000
Message-ID: <12018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12018
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to update my system to master today, failing at hscolor:

```
unpacking source archive /nix/store/3g73vbx3ydfii0a5h7f7nryjf72yljya-hscolour-1.23.tar.gz
source root is hscolour-1.23
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hscolour-1.23.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-hscolour-1.23.drv-0/Main.o )
Linking Setup ...
/nix/store/bl4bwi2hnscy9xcrivwiwxwphkfc65c6-ghc-7.10.3/lib/ghc-7.10.3/ghcpr_8TmvWUcS1U1IKHT0levwg3/libHSghc-prim-0.4.0.0-8TmvWUcS1U1IKHT0levwg3.a: file not recognized: Input/output error
collect2: error: ld returned 1 exit status
builder for ‘/nix/store/c0hybvb0qbw19rfg65vh83hfsjlvx63a-hscolour-1.23.drv’ failed with exit code 1
```

@peti Could this be related to the recent haskell updates?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12018
