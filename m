From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make it possible to override python3 pip
Date: Tue, 14 Jul 2015 11:47:58 +0000
Message-ID: <8813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8813
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python3 package at the moment bundles pip 6, which makes it ignore the one in pythonPackages.
I need pip 7+ for building https://github.com/ktosiek/pip2nix/.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8813
