From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellng.packages.*.mysql will fail to build, needs mysql_config in build environment
Date: Fri, 06 Feb 2015 16:08:03 +0000
Message-ID: <6201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6201
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to build a Haskell environment that includes the mysql package:

```
Setup: The program mysql_config is required but it could not be found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6201
