From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waf: make reproducible
Date: Mon, 22 Apr 2019 12:46:48 +0000
Message-ID: <60022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60022
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Make waf reproducible.

Please test to see if this is reproducible on your system:

```
grep REVISION= $(nix-build . -A waf )
```

I hope you get `REVISION="492eeeb1294054d82d4520c9c5990db3"`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60022
base-commit: 105bfc3ad3f014b4569c25d7a23da0d6412a72a5
