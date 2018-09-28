From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to build nix package with stack for running on other linux?
Date: Fri, 28 Sep 2018 07:26:09 +0000
Message-ID: <47454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47454
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i use stack with nix enable to build an binary.
but  i  can't copy it to run on other platform.
so can you offer me an example to build nix-package with stack?

```
mkdir -p bin && stack install --local-bin-path bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47454
