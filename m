From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade bumblebee
Date: Sun, 02 Feb 2014 10:01:31 +0000
Message-ID: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump bumblebee to 3.2.1
- Remove config.patch - options it added can be passed to ./configure now
- Remove the provided xorg.conf
- Make secondary X11 log to /var/log/X.bumblebee.log
- Add a module for bumblebee

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1661
base-commit: bb66a3ff6ce25350f3999b80932e40c91d079e73
