From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove `rust=rustc` alias
Date: Sat, 10 Jan 2015 01:32:04 +0000
Message-ID: <5681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5681
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was asked to add this for backwards comparability when I renamed `rust`
to `rustc` and added `rustcMaster`. It has been a few months so I'd hope
deprecating this is acceptable.

Also racer should have Rust's source as an explicit dependency because
compile time dependencies are not propagated by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5681
base-commit: 9aeb2cdc2b8c50d1ef2cc1e6afde06f5ac8c2148
