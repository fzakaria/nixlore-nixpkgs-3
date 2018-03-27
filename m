From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate should support nix-shell features
Date: Tue, 27 Mar 2018 21:39:04 +0000
Message-ID: <37945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37945
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The following features are currently absent from `buildRustCrate` which would be excellent for `nix-shell`:
- Shell-only dependencies, i.e.being able to use `cargo` from within the shell without adding build dependencies
- Setting of environment variables
- Setting build phases, especially running tests

This issue was brought up [in this thread](https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177555615)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37945
