From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of builderDefsPackage
Date: Mon, 22 Sep 2014 17:21:03 +0000
Message-ID: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have too many ways to write packages, let's get rid of ways we all agree they're deprecated. Any reason to keep builderDefsPackage?

```
$ git grep ^builderDefsPackage|wc -l
93
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4210
