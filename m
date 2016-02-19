From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option shows _module attributes
Date: Fri, 19 Feb 2016 10:34:17 +0000
Message-ID: <13120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13120
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-option foo -I `pwd`
Value:
{ _module = { args = { name = "foo"; }; check = true; }; bar = "baz"; }
```

We should probably ignore it. cc @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13120
