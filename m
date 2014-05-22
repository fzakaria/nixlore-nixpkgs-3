From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] transmission: Update from 2.82 -> 2.83 + fixes
Date: Thu, 22 May 2014 18:01:47 +0000
Message-ID: <2719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2719
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that for some reason the settings file got corrupted during the upgrade and the transmission service wouldn't start anymore.

To workaround the problem I had to do `rm /var/lib/transmission/.config/transmission-daemon/settings.json` and then restart the service.

I'm not sure what went wrong there or how to fix it...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2719
base-commit: 4d634e2baea60a02b63d17f27af37e64ee3e30f2
