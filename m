From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add --pure --impure in nix-build to avoid changing system-wide useSandbox
Date: Thu, 09 Nov 2017 13:20:38 +0000
Message-ID: <31440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31440
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Add `--pure` / `--impure` in `nix-build` to avoid changing system-wide `useSandbox` all the time.

### Steps to reproduce



## Technical details

* System: 17.09.2029.ab36c74390 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.2029.ab36c74390
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31440
