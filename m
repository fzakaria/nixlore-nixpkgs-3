From: "RamReso" <RamReso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate kotlin-language-server
Date: Tue, 22 Dec 2026 21:22:48 +0000
Message-ID: <606149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606149
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)
- Unstable (27.05)

### Problem Description

The [kotlin-language-server](https://github.com/fwcd/kotlin-language-server) project is now considered deprecated upstream. Its README states:

> There is now an [official language server](https://github.com/Kotlin/kotlin-lsp), so this project can be considered deprecated.

A PR adding the official Kotlin LSP to nixpkgs is already open: #587729

I propose deprecating the `kotlin-language-server` package in nixpkgs and pointing users to the new package once that PR has been merged.

### Notify maintainers

@vtuan10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606149
