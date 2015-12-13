From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Make fail2ban work again
Date: Sun, 13 Dec 2015 17:08:28 +0000
Message-ID: <11683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11683
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. fail2ban depends on the systemd python module which has changed location.
2. There was some problem with the location of installed files (issue #11534).
3. Update to the latest release (0.9.3 2015/08/01 - lets-all-stay-friends) for good measure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11683
base-commit: 12b64621fdef0e777e6cfe5b87f6840d63785cf9
