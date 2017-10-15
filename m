From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Print backtrace in `trace` output
Date: Sun, 15 Oct 2017 15:18:15 +0000
Message-ID: <30439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30439
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `builtins.trace` function is quite handy for probing state buried deep within a derivation. However, while trying to understand a cross-compiling bug I've seen my trace output printed multiple times. Without a stack backtrace (e.g. what `throw` would produce with `--show-trace`) this is quite difficult to interpret.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30439
