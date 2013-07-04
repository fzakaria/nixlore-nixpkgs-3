From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xdg-utils update (fixes problems with xdg-open)
Date: Thu, 04 Jul 2013 21:38:30 +0000
Message-ID: <717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/717
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific problem was that xdg-open opened everything in $BROWSER. Now it actually uses the xdg-mime database.

I believe @the-kenny wants this too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/717
base-commit: d1c3c10d95d7f92bed31c60c16823d745a1c478e
