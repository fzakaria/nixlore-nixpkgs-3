From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling Kerberos leaks implementation details
Date: Sat, 23 Apr 2016 14:52:59 +0000
Message-ID: <14928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14928
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 

```
services.kerberos_server.enable = true;
```

to configuration.nix and I return I got:

```
nixos-rebuild switch
building Nix...
building the system configuration...
error: attribute ‘heimdal’ missing, at /nix/store/0rb9zxfhc080mky5cxmhfqyyxlr4arbh-nixos-16.03.616.4ac4b35/nixos/nixpkgs/nixos/modules/services/system/kerberos.nix:3:4
(use ‘--show-trace’ to show detailed location information)
```

`16.03.616.4ac4b35 (Emu)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14928
