From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] version bump gtkpod from 1.0.0 to 2.1.4
Date: Wed, 30 Jul 2014 22:58:07 +0000
Message-ID: <3413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3413
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I updated gtkpod from a ridiculous old version to the newest one. Unfortunately gtkpod 2.1.4 has a new dependency anjuta, which itself had a few further dependencies that weren't available. So I added them all. Hopefully the change isn't to big.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3413
base-commit: e4e5502966636e1752005664c04baa06d13965a1
