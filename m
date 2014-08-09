From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Copy all so files over from nVidia blob
Date: Sat, 09 Aug 2014 00:01:20 +0000
Message-ID: <3499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3499
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just like #3498 but over all the .so.$versionNumbers files present. I was already bitten by not copying everything over since my #3498 as libEGL and libGLESv2 needed more libs. I _think_ this doesn't break anything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3499
base-commit: 83e29974d1e2bb50b9330b1b77ca58d63df70616
