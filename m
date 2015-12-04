From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hplip: fix evaluation error on staging
Date: Fri, 04 Dec 2015 17:00:02 +0000
Message-ID: <11460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11460
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from master (see commit ec980c7b1ec8a788dd25daacdc3d) onto staging. This fixes an evaluation error on hydra's staging-small; see for instance:

https://hydra.nixos.org/build/28465711/log

Locally tested with

```
nix-build nixos/release-small.nix -A nixpkgs.tarball
```

cc @vcunat (author of the patch)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11460
base-commit: 3c437a643fff579909702229c1a8521600feba16
