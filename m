From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bringing up aarch64 target
Date: Tue, 16 Feb 2016 16:55:17 +0000
Message-ID: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting with stdenvNative. This line is causing me headaches

```
-          then "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpm
```

It is in

```
pkgs/build-support/cc-wrapper/default.nix
```

I don't quite understand what it's for and deleting it doesn't seem to cause problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13042
