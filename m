From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Qt with accessibility support
Date: Wed, 25 Apr 2018 18:22:38 +0000
Message-ID: <39499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the Qt build, the following message is printed:

```
Checking for atspi... 
Trying source 0 (type pkgConfig) of library atspi ...
+ /nix/store/378vwwffwdp4pir08mfd6iz3nmj4zf7w-pkg-config-0.29.2/bin/pkg-config --exists --silence-errors atspi-2
pkg-config did not find package.
  => source produced no result.
test config.gui.libraries.atspi FAILED
```

cc @ttuegel

This probably prevents onboard auto-hiding to work with Qt apps.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39499
