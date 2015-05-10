From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix Hydra build of EventStore
Date: Sun, 10 May 2015 18:48:17 +0000
Message-ID: <7796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7796
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch the build.sh shebang to make it pure.

---

You can see the Hydra job failure here:

https://hydra.nixos.org/build/21992356

```
/nix/store/jg990hzan73yksf8gghmri5iszdrr8mg-stdenv/setup: ./build.sh: /usr/bin/env: bad interpreter: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7796
base-commit: 2818017347433bd222a6a65003bdafc5a940e393
