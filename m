From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fdr4 fails to start
Date: Mon, 23 Oct 2017 10:35:53 +0000
Message-ID: <30713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30713
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
> fdr4 
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
[1]    17295 abort      fdr4
```

### Steps to reproduce

Install fdr, run fdr4

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: 18.03pre118366.24c61cafa5 (Impala)
 version: 18.03pre118366.24c61cafa5
* Sandboxing enabled: yes

@NickHu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30713
