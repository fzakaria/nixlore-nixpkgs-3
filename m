From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: LAPACKE
Date: Sat, 14 Sep 2019 18:34:30 +0000
Message-ID: <68811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68811
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is strange that this is not packaged yet (!). There is a haskell version called jalla which has a description of

```
       description = "Higher level functions for linear algebra. Wraps BLAS and LAPACKE.";
```

but the LAPACKE itself doesn't have a package, while it is present in Ubuntu as `liblapacke-dev`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68811
