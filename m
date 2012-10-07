From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add jhc 0.8.0
Date: Sun, 07 Oct 2012 15:57:37 +0000
Message-ID: <139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rudimentary local testing done.

```
$ nix-env -iA jhc
$ echo 'module Main where main = print "Hello World."' > Main.hs; jhc Main.hs -o Main; ./Main
"Hello World."
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139
base-commit: 4454e45955e665f955e1176541bb8d195dfcb40c
