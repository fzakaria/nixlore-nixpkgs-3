From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird-bin: 38.3.0 -> 38.4.0
Date: Sat, 28 Nov 2015 07:50:29 +0000
Message-ID: <11319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11319
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Various security fixes
- Fixed issue where messages moves of multiple messages from a maildir folder to an mbox folder failed.

https://www.mozilla.org/en-US/thunderbird/38.4.0/releasenotes/

Unfortunately, Mozilla now provides only SHA512SUMS but not SHA1SUMS, and Nix does not support SHA-512 hash yet, so that I have to download all archives to calculate SHA-256 hashes when updating the sources.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11319
base-commit: 8cd52ce5f7cc8b949c77dc83b68188af7095de10
