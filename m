From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: add linux 3.12-rc2
Date: Wed, 25 Sep 2013 10:54:08 +0000
Message-ID: <1010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1010
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this kernel is not released yet, but i need user namespaces support. I didn't update linuxPackages_latest, because we probably want to wait for release.
USER_NS is pretty basic option (especially chromium users will be happy with sandbox), that's why i put it in common-config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1010
base-commit: 8e3df6a494c79fe46864a57a0738c6c43a1b4974
