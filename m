From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo requires binutils
Date: Sun, 09 Feb 2020 05:39:25 +0000
Message-ID: <79590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cargo doesn't work if `ar` isn't in the path.

**To Reproduce**
Steps to reproduce the behavior:
1. `cargo new app`
2. Add these to `Cargo.toml`:

     ureq = "0.11.4"

3. `cargo build` will fail with this message:

    error occurred: Failed to find tool. Is `ar` installed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79590
