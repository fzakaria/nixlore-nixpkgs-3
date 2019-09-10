From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [gmp] Fix shared windows cross compilation
Date: Tue, 10 Sep 2019 03:35:31 +0000
Message-ID: <68400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68400
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build dynamic/shared libraries when cross compiling `gmp`, we need to configure with
```
--disable-static --enable-shared
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68400
base-commit: 0256080d11b53acef115d7547ad3e33e7a879e10
