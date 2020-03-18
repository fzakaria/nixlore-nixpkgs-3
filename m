From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin regressions on hydra
Date: Wed, 18 Mar 2020 23:43:13 +0000
Message-ID: <82893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Seems that many darwin builds are now breaking suddenly. Seems to be a multitude of reasons. Just odd that it all seems to be specific to darwin.

https://hydra.nixos.org/eval/1576403

example error:
```
/nix/store/2kcifdkr7m14csgch00ajbz28irdwhff-bash-4.4-p23/bin/bash: /nix/store/r4fs9daiww3xcjrbdqd6av375ir8v7fn-cmake-3.16.5/bin/cmake: No such file or directory
make[2]: *** [source/blender/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82893
