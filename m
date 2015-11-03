From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] numpy: patch to remove large file test
Date: Tue, 03 Nov 2015 22:31:55 +0000
Message-ID: <10814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10814
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes an annoying test which takes a very long time and only ever fails if it crashes the system, which isn't great.

@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10814
base-commit: 37e5618203e007c5d2c1dbcb14dae159d180903b
