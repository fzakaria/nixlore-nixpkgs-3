From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox appliance: /etc/nixos/configuration is not writable
Date: Wed, 11 Sep 2019 13:41:37 +0000
Message-ID: <68499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68499
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configuration.nix` of NixOS OVA: https://releases.nixos.org/nixos/19.03/nixos-19.03.173481.8a30e242181/nixos-19.03.173481.8a30e242181-x86_64-linux.ova is not writable

```
ls -l /etc/nixos/configuration.nix 
-r--r--r-- 1 root root 1165 Sep 11 12:20 /etc/nixos/configuration.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68499
