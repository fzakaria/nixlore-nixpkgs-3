From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 41.0.2 -> 42.0
Date: Wed, 04 Nov 2015 12:42:21 +0000
Message-ID: <10821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10821
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Various security fixes 
- Private Browsing with Tracking Protection
- Control Center that contains site security and privacy controls https://wiki.mozilla.org/QA/Control_Center
- Indicator added to tabs that play audio with one-click muting
- WebRTC improvements
- Login Manager improvements

https://www.mozilla.org/en-US/firefox/42.0/releasenotes/

Unfortunately, Mozilla now provides only SHA512SUMS but not SHA1SUMS, and Nix does not support SHA-512 hash yet, so that I have to download all archives (8.4 GiB) to calculate those SHA-256 hashes when updating the `sources.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10821
base-commit: 827adff712dde127163c0422a970e29a02d061a4
