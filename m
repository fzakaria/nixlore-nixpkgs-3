From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Application.ini does not refer correctly
Date: Mon, 16 Jun 2014 02:51:25 +0000
Message-ID: <2959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2959
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed "version" to "17.0.11", added "esr" to the tarball download URL. This way Application.ini points to the correct path ("$out/lib/thunderbird-17.0.11/").

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2959
base-commit: 5f960cc8931450b2c62327f4beb928e65c226a66
