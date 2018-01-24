From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistent interface names in VMs
Date: Wed, 24 Jan 2018 16:15:57 +0000
Message-ID: <34233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34233
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using NixOS 39cd40f on a libvirtd VM (via NixOps), there is one networking device less than in VirtualBox and the name is different too. 

In the libvirtd VM, I have:
`enp0s2` and `lo`. 

In VirtualBox I have `enp0s3`, `enp0s8`, and `lo`.

### Steps to reproduce
Launch example from NixOps manual in VirtualBox and libvirtd respectively and run `ifconfig`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34233
