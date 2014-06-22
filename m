From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Sun, 22 Jun 2014 17:33:37 +0000
Message-ID: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syntax for logical statement in condition test was wrong. This bug caused the following annoying error messages for packages that uses cmake build system.  

```
bash: [: -v: unary operator expected
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3053
base-commit: 2eea864503cf26957e8c4c0b0471783fc139458e
