From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cyrus_sasl: fix version
Date: Wed, 24 May 2017 03:42:50 +0000
Message-ID: <26043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26043
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/commit/a60500ce7028a1888aa2e367cf69c53dd93e01b6 changed sasl version but did not update sha256, and there never were sasl 2.5.10, this is a version of cyrus imap.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26043
base-commit: 454041a557b39cb030e8e53a723844ec0cefdaa3
