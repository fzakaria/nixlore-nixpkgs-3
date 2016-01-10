From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update LLVM, unstable Rust and crate.io registry
Date: Sun, 10 Jan 2016 17:52:26 +0000
Message-ID: <12304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12304
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also drops Rust-specific LLVM patch and enables system LLVM for unstable Rust.

Cargo release fails to build with nightly Rust, so I've added `cargoUnstable` pointing at the git snapshot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12304
base-commit: 82af770fa6d3a6aa83eaf4fc5ef3b083401921f8
