From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix mpd configuration (enclosing quotes needed).
Date: Sat, 14 Mar 2015 12:11:28 +0000
Message-ID: <6803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6803
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error:

```
mpd-start[4675]: tokenizer: line 8: '"' expected
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6803
base-commit: e09c725b0eb1697ed1b6d7a1c8ac925657c6eaa5
