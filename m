From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remove carnix from the nixpkgs manual
Date: Sun, 10 Mar 2019 10:12:55 +0000
Message-ID: <57235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57235
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `carnix -o hello.nix --src ./. Cargo.lock --standalone` as described in `rust.section.md` yields
```
error: Found argument '-o' which wasn't expected, or isn't valid in this context
```
Environment: carnix version 0.9.8 (`nixpkgs-unstable.carnix`).

cc @P-E-Meunier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57235
