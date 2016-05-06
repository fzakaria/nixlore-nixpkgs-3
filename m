From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amarok is unusable
Date: Fri, 06 May 2016 09:32:01 +0000
Message-ID: <15264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15264
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Amarok installs, but then errors at startup informing the user "Amarok could not find any collection plugins. It is possible that Amarok is installed under the wrong prefix".
### Steps to reproduce

```
nix-env -i amarok
amarok
```
## Technical details
- System: 16.03.678.2597f52 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 6.03.678.2597f52

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15264
