From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: truecrypt: symbol lookup error: /run/opengl-driver/lib/libEGL.so.1: undefined symbol: wl_proxy_marshal_constructor_versioned
Date: Sun, 02 Oct 2016 12:27:35 +0000
Message-ID: <19162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19162
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running `truecrypt` I get:

```
truecrypt: symbol lookup error: /run/opengl-driver/lib/libEGL.so.1: undefined symbol: wl_proxy_marshal_constructor_versioned
```
### Steps to reproduce

(I guess:) Install truecrypt from latest unstable and try to run it.
## Technical details
- System: 17.03pre92039.adfcc2d (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre92039.adfcc2d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19162
