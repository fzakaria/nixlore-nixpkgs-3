From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impressive broken
Date: Fri, 17 Mar 2017 08:06:09 +0000
Message-ID: <23980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23980
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Welcome to Impressive version 0.11.1
Detected screen size: 1680x1050 pixels
FATAL: failed to load the SDL library
This likely means that your graphics driver or hardware is too old.
```

### Steps to reproduce
`$ nix-shell -p impressive --run 'impressive some/presentation.pdf'`

## Technical details
- System: 17.03beta320.ade5837 (Gorilla)
- Nix version: nix-env (Nix) 1.11.7
- Nixpkgs version: "17.03beta320.ade5837" ; also occurs on master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23980
