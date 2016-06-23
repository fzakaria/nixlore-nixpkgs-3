From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error description is printed 3 times during nixos-rebuild
Date: Thu, 23 Jun 2016 12:01:08 +0000
Message-ID: <16453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16453
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `configuration.nix` has errors (syntax, for example), error message is duplicated 3 times:

```
building Nix...
error: undefined variable ‘redirect’ at /etc/nixos/services/nginx.nix:287:23
(use ‘--show-trace’ to show detailed location information)
error: undefined variable ‘redirect’ at /etc/nixos/services/nginx.nix:287:23
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
error: undefined variable ‘redirect’ at /etc/nixos/services/nginx.nix:287:23
(use ‘--show-trace’ to show detailed location information)
```
## Technical details
- System: 16.03.955.ea170ed (Emu)
- Nix version:  1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16453
