From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: readline does not install pkgconfig files.
Date: Mon, 20 May 2019 12:12:03 +0000
Message-ID: <61750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61750
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I expected readline to install pkgconfig definitions.

### Steps to reproduce

```
$ nix-shell -p pkgconfig readline
$ pkg-config --cflags readline
Package readline was not found in the pkg-config search path.
Perhaps you should add the directory containing `readline.pc'
to the PKG_CONFIG_PATH environment variable
No package 'readline' found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61750
