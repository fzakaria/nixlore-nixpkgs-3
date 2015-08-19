From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: Fix for Darwin
Date: Wed, 19 Aug 2015 18:58:04 +0000
Message-ID: <9346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9346
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin `pass` fails to install:

```
error: Package ‘xdotool-2.20110530.1’ in ‘/Users/.../nixpkgs/pkgs/tools/X11/xdotool/default.nix:19’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

This pull request fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9346
base-commit: 8f59f4c78c44be83600d4a9e3dfbb87ff602c261
