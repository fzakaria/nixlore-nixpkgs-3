From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucash 2.6 package, partially broken (no HTML reports)
Date: Sat, 07 Nov 2015 15:12:27 +0000
Message-ID: <10865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10865
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged gnucash 2.6.9.

After some effort (if you use --logto stderr, you can even see error messages!), I got it to mostly work, except for HTML reports.

I would be tempted to merge it either as-is, or with a broken = true flag, because this is at least the third time that somebody has tried to package gnucash 2.6, never with complete success.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10865
base-commit: c35e349409cb1e790b507542e7103da26287ac5f
