From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl caches based on sha256, even when url is changed
Date: Thu, 27 Aug 2015 19:28:51 +0000
Message-ID: <9484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9484
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this just caused me some confusion. I updated a package's version but forgot to change the sha256. When I built, nix transparently substituted the old version from tarballs.nixos.org.

I can see where this behavior would be handy, but it can also cause problems

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9484
