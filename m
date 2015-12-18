From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 13:21:37 +0000
Message-ID: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifies libvirt package to search for configs in /var/lib and changes
libvirtd service to copy the default configs to the new location.

This enables the user to change e.g. the networking configuration with
virsh or virt-manager and keep those settings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11809
base-commit: c29df5f8a7122fbc9411765156ab42c12baadbbb
