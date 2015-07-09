From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wpa_supplicant: apply security patch 2015-5
Date: Thu, 09 Jul 2015 04:18:54 +0000
Message-ID: <8715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8715
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://w1.fi/security/2015-5/incomplete-wps-and-p2p-nfc-ndef-record-payload-length-validation.txt

The patch http://w1.fi/security/2015-5/0001-NFC-Fix-payload-length-validation-in-NDEF-record-par.patch
doesn't apply cleanly to the wpa_supplicant 2.4 sources, so I've committed a patched patch to nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8715
base-commit: 6d6eb1913a38adf6fcd5c7bbab1208da9dc6d456
