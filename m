From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] init list helper
Date: Tue, 16 Sep 2014 16:06:52 +0000
Message-ID: <4119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4119
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion for list helper

```
nix-repl> lib.init [ 1 2 3 4 ]
[ 1 2 3 ]

nix-repl> lib.elem 4 (lib.init [ 1 2 3 4 ])
false
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4119
base-commit: e2331b52cde23a3754067636a76ebeb7bdccec6f
