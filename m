From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Bionic from source
Date: Tue, 03 Apr 2018 21:21:10 +0000
Message-ID: <38411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38411
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This will give more robust support for Android (hopefully).

Here is the original comment:

```
  # TODO(@Ericson2314): Build bionic libc from source
  bionic = assert hostPlatform.useAndroidPrebuilt;
    androidenv.androidndkPkgs.libraries;
```

Tracking progress on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38411
