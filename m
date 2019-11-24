From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virsh define ...` looks for qemu in /usr/bin
Date: Sun, 24 Nov 2019 14:03:00 +0000
Message-ID: <74042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74042
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
sudo virsh define template.xml 
error: Failed to define domain from template.xml
error: Cannot check QEMU binary /usr/bin/qemu-system-x86_64: No such file or directory
```

**To Reproduce**
Activate the libvirt module and install `virt-manager` (might not be necessary).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74042
