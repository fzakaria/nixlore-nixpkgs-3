From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] facetimehd: PCIe webcam support for Macbooks
Date: Wed, 30 Dec 2015 15:59:53 +0000
Message-ID: <12038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12038
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still early days for this driver and users will have to perform the occasional rmmod/modprobe dance.

That being said, it still beats restarting to OSX everytime for video meetings (Hangouts on Firefox and Chromium works).

This seems to behave reasonably on my MacBookPro11,3 running kernels 4.1, 4.2 and 4.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12038
base-commit: 71a4d369832e54cb8bb732c97d1773eb14ed4bd6
