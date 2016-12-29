From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wai-app-file-cgi mentions non-existant attribute
Date: Thu, 29 Dec 2016 14:24:04 +0000
Message-ID: <21498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21498
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The common haskell configuration file defines some overrides for wai-app-file-cgi but the override for http-client no longer exists. I'm unsure whether the right thing to do is to delete the line or a more intricate fix is required.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L1097

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21498
