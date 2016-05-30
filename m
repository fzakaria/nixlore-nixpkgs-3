From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
Date: Mon, 30 May 2016 17:23:25 +0000
Message-ID: <15835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15835
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ remmina 
/run/current-system/sw/bin/remmina: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```
## Technical details
- System: 16.09pre84456.b7c38c7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre84456.b7c38c7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15835
