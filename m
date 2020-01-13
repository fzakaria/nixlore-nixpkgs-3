From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gparted unable to use exfat filesystem
Date: Mon, 13 Jan 2020 07:41:54 +0000
Message-ID: <77599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77599
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System: NixOS 19.09

Problem:
The exfat option is not available when creating/formatting a partition with gparted even though the exfat filesystem is enabled in /etc/nixos/configuration.nix via `boot.supportedFilesystems = [ "ntfs" "exfat" ];` 

Additionally I tried  installing the `exfat` package from nixpkgs but that didn't help.

Manually executing mkfs.exfat works

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - gparted
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77599
