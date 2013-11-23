From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] TuxOnIce: Add a 3.10 linux kernel with the TuxOnIce hibernation patch
Date: Sat, 23 Nov 2013 16:31:26 +0000
Message-ID: <1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1268
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also updates the hibernate script from 1.98.1 to 2.0

I failed to get suspend or hibernation to work on a default kernel on a particular machine, but with the TuxOnIce patch it seems to work quite well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1268
base-commit: 608bfa50ff72dec8256e23723d0cb85e083fcc9e
