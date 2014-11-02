From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sage fixes
Date: Sun, 02 Nov 2014 20:21:28 +0000
Message-ID: <4788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4788
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches fix metadata and updates the download URL for the sage package (see #4784).
Note that version 6.1.1 is obsolete, but version 6.3 will not build for me.
I assume 6.1.1 once did build for someone and have opted to fix the url rather
than do a version bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4788
base-commit: 2b61f0b204d6306a54a002c61d5f285142adc3cf
