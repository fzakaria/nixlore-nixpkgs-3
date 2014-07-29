From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: overwriting
Date: Tue, 29 Jul 2014 12:02:13 +0000
Message-ID: <3397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got:

```
$ sudo nixos-generate-config
writing /etc/nixos/hardware-configuration.nix...
warning: not overwriting existing /etc/nixos/configuration.nix
```

The file did get overwritten. I'm quite indifferent on the issue whether it's better to overwrite or not by default, but the current inconsistency is no good.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3397
