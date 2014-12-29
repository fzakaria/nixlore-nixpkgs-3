From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backport fixed port for nfs mountd to 14.04
Date: Mon, 29 Dec 2014 01:34:41 +0000
Message-ID: <5498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5498
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this patch
  a735c308b69f4809eada30622279ae9fff03b016
be backported to nfsd.nix in release-14.04?

A similar patch for lockd was also backported:
https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/services/network-filesystems/nfsd.nix
https://github.com/NixOS/nixpkgs/commits/release-14.04/nixos/modules/services/network-filesystems/nfsd.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5498
