From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade Plex package
Date: Tue, 22 Sep 2015 03:55:07 +0000
Message-ID: <9996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9996
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried upgrading the Plex package by changing version, vsnHash and sha256.

```
version = "0.9.12.11.1406"
vsnHash = "8403350"
sha256 = "295174b3617d699f11ecc22bc603a579e2291fe6ba55a536711acafd64455390"
```

After upgrade, when trying to start Plex I get:

```
error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9996
