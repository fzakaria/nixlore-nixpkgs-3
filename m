From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Thu, 28 Aug 2014 16:43:36 +0000
Message-ID: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to before, please review not the whole change at once, but first the first commit as a commit that doesn't changes any derivation or output hash; then the second commit is the change over that that actually changes hashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3833
base-commit: 6734f37ec6b7d263374f0a6ef9a1cdeab68be1d2
