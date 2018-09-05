From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make NixOS more SSD-friendly
Date: Wed, 05 Sep 2018 18:17:29 +0000
Message-ID: <46109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46109
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed NixOS on my 128 GB SSD, but every so often find myself running out of space, despite the occasional [maintenance](https://nixos.wiki/wiki/Garbage_Collection).

NixOS solves reproducability at the cost of storing multiple OS revisions.
SSDs give increased performance, but are costlier, meaning they'll generally easily get full.

It'd be great to get the best of both here. I think this would look like having most of `/nix/store` installed on an HDD, while allowing anything part of the 'active' revision to get copied to an SSD for the performance boost.

I don't know if anyone has considered this so far, or if this should go in Nix instead, but I wanted to just put this out there to gather feedback / thoughts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46109
