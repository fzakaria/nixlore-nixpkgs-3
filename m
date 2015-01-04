From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS base images seem awfully big
Date: Sun, 04 Jan 2015 21:04:58 +0000
Message-ID: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal 64-bit 14.12 image on nixos.org is 315 MB. Intuitively (and perhaps naively), it doesn't feel like the minimal one _needs_ to be much larger than the bootstrap-tools.tar.gz (24 MB) that underlies nixpkgs, along with the contents of nixpkgs itself (a few MB) and the nix toolset. Any subsequent needs can be retrieved from the binary cache, I think?

Is there a reason the image is so much larger than that? Is there a breakdown of what eats up most of the space?

I was mostly just taken aback by the size of the Amazon AMIs and Vagrant boxes for NixOS, since it feels like lightweight provisioning of new boxes can be yet another place where NixOS really shines.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5581
