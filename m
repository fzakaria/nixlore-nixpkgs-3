From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rust pkg-config patch script had hard-coded /nix/store
Date: Tue, 12 Jan 2016 16:16:48 +0000
Message-ID: <12337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12337
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into [an issue](https://github.com/alexcrichton/git2-rs/issues/77#issuecomment-169822580) installing cargo.  Turns out this patch wasn't firing because my store isn't _/nix/store_.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12337
base-commit: 022a05b07b24ec4c2795e3972a4f7e6d248d99b2
