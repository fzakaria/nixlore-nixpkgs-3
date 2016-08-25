From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exa: Fix impure Cargo dependency
Date: Thu, 25 Aug 2016 22:04:45 +0000
Message-ID: <18002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18002
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`exa` has an impure cargo dependency (git repository without any ref/hash attached in `Cargo.toml`)
### Steps to reproduce

`nix-build '<nixpkgs>' -A exa`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18002
