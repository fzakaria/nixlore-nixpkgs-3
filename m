From: "xuzhao9" <xuzhao9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs 24.5 fails to build on OS X El Capitan
Date: Mon, 05 Oct 2015 21:49:32 +0000
Message-ID: <10247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10247
X-GitHub-Login: xuzhao9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i emacs
```

gives following error:

```
ld: library not found for -lSystem
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```

This happens when nix is trying to build CoreFoundation.framework.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10247
