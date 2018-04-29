From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: '-fno-strict-overflow'-warnings litter certain builds on darwin
Date: Sun, 29 Apr 2018 21:19:59 +0000
Message-ID: <39687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39687
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building C++ on darwin, oftentimes the following warning litters the logs:
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39687
