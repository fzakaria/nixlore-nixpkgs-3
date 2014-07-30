From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Licenses: prefer spdx.org and improve docs
Date: Wed, 30 Jul 2014 18:21:20 +0000
Message-ID: <3408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://spdx.org was suggested in related threads. It seems the best shot at standardizing license `shortName`s and providing stable links to the licenses.

I'm not sure about the other style introduced by the third commit: allowing e.g. `license = licenses."GPL-2.0+";` in addition to `license = licenses.gpl2Plus;`.

Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3408
base-commit: e4e5502966636e1752005664c04baa06d13965a1
