From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fixes to build inkscape on Darwin
Date: Wed, 08 Apr 2015 05:08:44 +0000
Message-ID: <7257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7257
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these changes Inkscape builds on Darwin. However, it still
produces the following error when run:

```
dyld: Library not loaded: libopenjp2.7.dylib ...
```

This error will be resolved when staging is merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7257
base-commit: bee0ccd1f53ca69a6f433c0b49927c7e86041179
