From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Hide vboxnet0 from NetworkManager UI
Date: Sat, 07 Nov 2015 13:13:39 +0000
Message-ID: <10862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10862
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a configuration option to specify interfaces that won't be managed by NM (`networking.networkmanager.unmanaged`), and adds vboxnet0 to it when VirtualBox host is enabled.
This should solve #7912 for VirtualBox.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10862
base-commit: 6687047a049a5c5d6dc2dc895e42d1af4fce9674
