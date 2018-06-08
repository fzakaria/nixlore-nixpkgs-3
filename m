From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 quick launch Alt-F2 shortcut stopped working
Date: Fri, 08 Jun 2018 09:15:41 +0000
Message-ID: <41665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41665
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pressing Alt-F2 is supposed to bring up Plasma5 quick launch. `xev` shows that Alt and F2 are working properly. 

### Steps to reproduce
Unknown

## Workaround
Logout and login

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.47, NixOS, 18.03.git.0f73fef (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: https://github.com/NixOS/nixpkgs/tree/0f73fef53a97ff68205715d6ab6c0362db95b32f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41665
