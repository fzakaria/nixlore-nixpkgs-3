From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duosec no longer installable on 15.09/16.04
Date: Sun, 27 Sep 2015 10:03:19 +0000
Message-ID: <10088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10088
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
#  nixos-rebuild switch                                     
building Nix...
building the system configuration...
error: attribute ‘sshd’ missing, at /nix/store/rcca1130435kn1sg64rv5qb66qcmvjln-nixos-15.09.453.dc18f39/nixos/nixpkgs/nixos/modules/security/duosec.nix:28:16
(use ‘--show-trace’ to show detailed location information)
```

config.ids.uids.sshd was removed last c0f70b4

Should we bring this uid back?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10088
