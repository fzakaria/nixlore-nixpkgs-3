From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bundle NixOS images we build with a channel pointing at the nixpkgs that built them
Date: Mon, 15 Jun 2015 01:05:42 +0000
Message-ID: <8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8340
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, you can't call `nixos-rebuild switch` and friends on a custom NixOS image without downloading a ton of stuff and aligning yourself to an official release of NixOS.

I've got some prototype code that does this but it's kind of unpleasant to work with, because with every change you make to your repository, you have to rebuild the image. If anyone has ideas on how to make this better, I'd love to hear them!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8340
