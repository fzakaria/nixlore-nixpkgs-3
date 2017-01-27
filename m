From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesos broken due to dependency on libnl-3
Date: Fri, 27 Jan 2017 22:01:00 +0000
Message-ID: <22213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22213
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/47090295

```
checking for nl_has_capability in -lnl-3... no
configure: error: cannot find libnl-3
-------------------------------------------------------------------
We need libnl-3 for building network isolator!

Please install libnl3 (version 3.2.26 or higher):
https://github.com/thom311/libnl/releases
-------------------------------------------------------------------
```

cc: @cstrahan @kamilchm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22213
