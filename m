From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: nettle_3 removal
Date: Tue, 29 Dec 2026 14:56:06 +0000
Message-ID: <608959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608959
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nettle_3 should be removed now after the switch to nettle_4 by default. This Issue tracks exactly that.

## Package list
- [ ] wslay - https://github.com/tatsuhiro-t/wslay/issues/74
- [ ] sequoia-sq
- [ ] freewheeling - https://github.com/free-wheeling/freewheeling/issues/34
- [ ] meli - https://git.meli-email.org/meli/meli/issues/842
- [ ] openpgp-ca - via nettle-sys
- [ ] pike
- [ ] python3Packages.johnnycanencrypt - via nettle-sys
- [ ] qq
- [ ] ripasso-cursive - via nettle-sys
- [ ] sequoia-chameleon-gnupg
- [ ] sequoia-git
- [ ] sequoia-sop
- [ ] sequoia-sqv
- [ ] sequoia-wot
- [ ] viking - https://github.com/viking-gps/viking/issues/359 awaiting new version

All the sequoia packages will be switched to openssl: https://github.com/NixOS/nixpkgs/pull/598119

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608959
