From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt applications fail due to xcb plugin mismatch
Date: Thu, 23 Mar 2017 22:03:09 +0000
Message-ID: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
% nix-shell -p openshot-qt

[nix-shell:~]$ openshot-qt
Loaded modules from current directory: /nix/store/0r6czdfcgfwqgar2sbz5zhrbysrmkn80-openshot-qt-2.1.0/lib/python3.5/site-packages
      launch:INFO ------------------------------------------------
      launch:INFO    OpenShot (version 2.1.0)
      launch:INFO ------------------------------------------------
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: minimal, offscreen, xcb.

Reinstalling the application may fix this problem.
Aborted

[nix-shell:~]$

```

## Technical details

- System: 17.03beta320.ade5837 (Gorilla)
- Nix version: nix-env (Nix) 1.11.7
- Nixpkgs version: "17.03beta617.f3a9ccc"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24256
